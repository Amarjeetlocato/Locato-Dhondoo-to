# Dhondoo To - Verified Android Release Script
# Builds, Hashes, Uploads & Verifies Release APK on Cloudflare R2
$ErrorActionPreference = "Stop"

Write-Host "==================================================" -ForegroundColor Cyan
Write-Host "Dhondoo To - Verified Android Release Pipeline" -ForegroundColor Cyan
Write-Host "==================================================" -ForegroundColor Cyan

# AUTO-DETECT AWS CLI IF NOT IN PATH
if (-not (Get-Command aws -ErrorAction SilentlyContinue)) {
    $AwsDefaultPath = "C:\Program Files\Amazon\AWSCLIV2"
    if (Test-Path "$AwsDefaultPath\aws.exe") {
        $env:PATH = "$AwsDefaultPath;$env:PATH"
    }
}

# 0. LOAD LOCAL R2.ENV IF PRESENT
$EnvFile = ".\scripts\r2.env"
if (Test-Path $EnvFile) {
    Write-Host "Loading credentials from $EnvFile..." -ForegroundColor Yellow
    Get-Content $EnvFile | ForEach-Object {
        $line = $_.Trim()
        if ($line.Length -gt 0 -and (-not $line.StartsWith("#")) -and $line.Contains("=")) {
            $parts = $line.Split("=", 2)
            $key = $parts[0].Trim()
            $val = $parts[1].Trim()
            if ($key.Length -gt 0 -and $val.Length -gt 0) {
                [System.Environment]::SetEnvironmentVariable($key, $val, "Process")
            }
        }
    }
}

# 1. READ VERSION FROM PUBSPEC.YAML
$PubspecPath = ".\pubspec.yaml"
if (-not (Test-Path $PubspecPath)) {
    throw "pubspec.yaml not found in current directory!"
}

$PubspecContent = Get-Content $PubspecPath -Raw
if ($PubspecContent -match 'version:\s*(\d+\.\d+\.\d+)\+(\d+)') {
    $Version = $Matches[1]
    $VersionCode = [int]$Matches[2]
} else {
    $Version = "1.0.2"
    $VersionCode = 3
}

Write-Host "Target Version: v$Version (Build: $VersionCode)" -ForegroundColor Yellow

# 1.1 CHECK RELEASE KEYSTORE CONFIG (KEY.PROPERTIES)
$KeyPropsPath = ".\android\key.properties"
if (Test-Path $KeyPropsPath) {
    Write-Host "Release Keystore Config (android/key.properties) Verified!" -ForegroundColor Green
} else {
    Write-Host "WARNING: android/key.properties missing! Release APK will use debug fallback signature." -ForegroundColor Yellow
    Write-Host " (Copy android/key.properties.example to android/key.properties and set your release keystore details for Google Auth & Razorpay)." -ForegroundColor Yellow
}

# CONFIGURATION
$Bucket = if ($env:CLOUDFLARE_R2_BUCKET) { $env:CLOUDFLARE_R2_BUCKET } else { "dhondooto-media" }
$AccountId = if ($env:CLOUDFLARE_ACCOUNT_ID) { $env:CLOUDFLARE_ACCOUNT_ID } else { "7ab394cd1a3511ef4ec0af62d58deda1" }
$PublicBaseUrl = if ($env:CLOUDFLARE_PUBLIC_BASE_URL) { $env:CLOUDFLARE_PUBLIC_BASE_URL } else { "https://media.dhondooto.com" }

$Apk = ".\build\app\outputs\flutter-apk\app-release.apk"
$ObjectKey = "android/releases/dhondoo-to-$Version.apk"
$Endpoint = "https://$AccountId.r2.cloudflarestorage.com"

$TempFile = Join-Path $env:TEMP "dhondoo-r2-verify.apk"
$Manifest = Join-Path $env:TEMP "dhondoo-latest.json"

# 2. CHECK OR BUILD APK
if (-not (Test-Path $Apk)) {
    Write-Host "Release APK not found at $Apk. Building release APK..." -ForegroundColor Yellow
    flutter build apk --release
    if (-not (Test-Path $Apk)) {
        throw "APK build failed! Path not found: $Apk"
    }
}

if (-not $env:AWS_ACCESS_KEY_ID -or -not $env:AWS_SECRET_ACCESS_KEY -or ($env:AWS_ACCESS_KEY_ID -eq "YOUR_CLOUDFLARE_R2_ACCESS_KEY_ID")) {
    throw "Error: Cloudflare R2 credentials missing! Please edit scripts/r2.env with your real R2 API Token keys."
}

# 3. ORIGINAL SHA256 HASH
$OriginalHash = (Get-FileHash $Apk -Algorithm SHA256).Hash
Write-Host "Original Local APK SHA256: $OriginalHash" -ForegroundColor Green

# 4. UPLOAD VERSIONED APK TO CLOUDFLARE R2
Write-Host "Uploading $ObjectKey to Cloudflare R2..." -ForegroundColor Yellow
aws s3 cp $Apk "s3://$Bucket/$ObjectKey" --endpoint-url $Endpoint --region auto --content-type "application/vnd.android.package-archive" --cache-control "public, max-age=31536000, immutable"

if ($LASTEXITCODE -ne 0) {
    throw "APK upload to Cloudflare R2 failed."
}

# 5. DOWNLOAD AND VERIFY SHA256 HASH (CACHE BUSTED VERIFICATION URL)
$Ticks = (Get-Date).Ticks
$DownloadUrl = "$PublicBaseUrl/$ObjectKey"
$VerifyUrl = "$PublicBaseUrl/$ObjectKey`?t=$Ticks"

Write-Host "Downloading back from $VerifyUrl to verify integrity..." -ForegroundColor Yellow

Invoke-WebRequest -Uri $VerifyUrl -OutFile $TempFile

$DownloadedHash = (Get-FileHash $TempFile -Algorithm SHA256).Hash
Write-Host "Downloaded R2 APK SHA256: $DownloadedHash" -ForegroundColor Green

if ($OriginalHash -ne $DownloadedHash) {
    throw "HASH MISMATCH! Uploaded file is corrupted. Release CANCELLED."
}

Write-Host "APK VERIFIED SUCCESSFULLY! Hashes Match 100%." -ForegroundColor Green

# 6. CREATE & PUBLISH RELEASE MANIFESTS (LATEST.JSON & VERSION.JSON)
$Release = @{
    version = $Version
    versionCode = $VersionCode
    buildNumber = $VersionCode
    apk = $ObjectKey
    downloadUrl = $DownloadUrl
    sha256 = $OriginalHash
    verified = $true
    releaseDate = (Get-Date).ToUniversalTime().ToString("o")
}

$Release | ConvertTo-Json -Depth 5 | Set-Content -Path $Manifest -Encoding utf8

Write-Host "Publishing latest metadata (android/updates/latest.json)..." -ForegroundColor Yellow
aws s3 cp $Manifest "s3://$Bucket/android/updates/latest.json" --endpoint-url $Endpoint --region auto --content-type "application/json" --cache-control "no-cache, max-age=0, must-revalidate"

if ($LASTEXITCODE -ne 0) {
    throw "Manifest update failed."
}

# SYNC LEGACY URLS FOR SMART BANNER & VERSION LISTENER
Write-Host "Syncing legacy static URL (apk/app-release.apk)..." -ForegroundColor Yellow
aws s3 cp $Apk "s3://$Bucket/apk/app-release.apk" --endpoint-url $Endpoint --region auto --content-type "application/vnd.android.package-archive" --cache-control "no-cache, max-age=0, must-revalidate"

Write-Host "Syncing legacy version.json (apk/version.json)..." -ForegroundColor Yellow
aws s3 cp $Manifest "s3://$Bucket/apk/version.json" --endpoint-url $Endpoint --region auto --content-type "application/json" --cache-control "no-cache, max-age=0, must-revalidate"

Write-Host "==================================================" -ForegroundColor Green
Write-Host "RELEASE PUBLISHED SUCCESSFULLY: v$Version (Build $VersionCode)" -ForegroundColor Green
Write-Host "Download URL: $DownloadUrl" -ForegroundColor Green
Write-Host "Static Download URL: https://media.dhondooto.com/apk/app-release.apk" -ForegroundColor Green
Write-Host "Verified SHA256: $OriginalHash" -ForegroundColor Green
Write-Host "==================================================" -ForegroundColor Green
