# 🚀 Automated Production Deployment Guide: Cloudflare Pages + GitHub Actions

This repository is pre-configured with a **fully automated Zero-Touch CI/CD pipeline**. Whenever you `git push` or merge code into `main` or `master`, GitHub Actions automatically compiles Flutter Web in production mode and deploys it globally on **Cloudflare Pages CDN** (targeting 1,00,000 users/minute traffic).

---

## 🛠️ One-Time Setup Checklist

Follow these steps once to connect your GitHub Repository to Cloudflare Pages:

### Step 1: Obtain Cloudflare Credentials

1. **Get Cloudflare Account ID**:
   - Log in to your [Cloudflare Dashboard](https://dash.cloudflare.com/).
   - Click on any domain or navigate to **Workers & Pages** -> **Overview**.
   - Your **Account ID** is located in the right sidebar or URL bar (`https://dash.cloudflare.com/<ACCOUNT_ID>`).

2. **Create Cloudflare API Token**:
   - Go to [Cloudflare Profile > API Tokens](https://dash.cloudflare.com/profile/api-tokens).
   - Click **Create Token**.
   - Use the **Cloudflare Pages** template OR select **Custom Token**:
     - **Permissions**: `Account` -> `Cloudflare Pages` -> `Edit`
     - **Account Resources**: `Include` -> `All accounts` (or your specific account)
   - Click **Continue to Summary** -> **Create Token**.
   - Copy the generated API token securely.

---

### Step 2: Configure GitHub Secrets

Navigate to your repository on GitHub:
`GitHub Repository > Settings > Secrets and variables > Actions > New repository secret`

Add the following required secrets:

| Secret Name | Description | Example / Default |
| :--- | :--- | :--- |
| `CLOUDFLARE_ACCOUNT_ID` | **(Required)** Cloudflare Account ID | `a1b2c3d4e5f6...` |
| `CLOUDFLARE_API_TOKEN` | **(Required)** Cloudflare Custom API Token with Pages Edit permissions | `vX9aB_...` |
| `CLOUDFLARE_PROJECT_NAME` | *(Optional)* Cloudflare Pages project name in Cloudflare Dashboard | `locato-web` (default) |
| `PROD_API_URL` | *(Optional)* Backend REST API endpoint URL | `https://api.dhondoto.com` |
| `PROD_WS_URL` | *(Optional)* Backend WebSocket endpoint URL | `wss://api.dhondoto.com/ws` |

---

### Step 3: Create Cloudflare Pages Project (First Deployment)

1. Go to **Workers & Pages** in Cloudflare Dashboard.
2. Click **Create Application** > **Pages** > **Create via Direct Upload**.
3. Set the project name to match `CLOUDFLARE_PROJECT_NAME` (e.g., `locato-web`).
4. Click **Create Project**. (The GitHub Action will handle all future uploads automatically!).

---

## ⚡ How the Automated Deployment Works

```
                     ┌───────────────────────────┐
                     │   Developer git push      │
                     │  (branch: main / master)  │
                     └─────────────┬─────────────┘
                                   │
                                   ▼
                     ┌───────────────────────────┐
                     │   GitHub Actions CI/CD    │
                     │  - Flutter SDK 3.24       │
                     │  - Tree shaking           │
                     │  - Compile to Web Release │
                     └─────────────┬─────────────┘
                                   │
                                   ▼
                     ┌───────────────────────────┐
                     │ Cloudflare Wrangler API   │
                     │ (pages deploy build/web)  │
                     └─────────────┬─────────────┘
                                   │
                                   ▼
                     ┌───────────────────────────┐
                     │ Cloudflare Global Edge    │
                     │ 300+ Edge Data Centers    │
                     │ 100,000 req/min Capable   │
                     └───────────────────────────┘
```

1. **Trigger**: Every time code is committed and pushed to `main` or `master`:
   ```bash
   git add .
   git commit -m "feat: updated chat UI and backend connection"
   git push origin main
   ```
2. **Build**: GitHub Actions spins up an isolated Ubuntu runner, caches Flutter dependencies, applies production `--dart-define` flags, and runs `flutter build web --release`.
3. **Deploy**: The compiled output directory `build/web` is deployed directly to Cloudflare Pages via Wrangler API.
4. **Instant Propagation**: Cloudflare's 300+ edge locations update within seconds.

---

## 🌐 High Concurrency & SPA Optimization Architecture

### SPA Deep-Linking Fix (`web/_redirects`)
Flutter Web uses client-side routing (`go_router`). Cloudflare Pages is configured with:
```
/*    /index.html    200
```
This ensures direct URLs (e.g., `/chat`, `/settings`) return `index.html` with HTTP 200 instead of a 404 error when refreshed or accessed directly.

### Edge Caching Strategy (`web/_headers`)
Designed to seamlessly handle **1,00,000 active users per minute** without origin load:
- **Immutable Static Assets (`/assets/*`, `/canvaskit/*`, `*.js`, `*.wasm`, `*.css`)**:
  `Cache-Control: public, max-age=31536000, immutable`
- **Zero-Cache Entry Points (`index.html`, `flutter_bootstrap.js`, `version.json`)**:
  `Cache-Control: no-cache, no-store, must-revalidate`
  *Guarantees users immediately receive new deployments without clearing browser cache.*

---

## 🔍 Monitoring & Verification

1. **Check Deployment Status**:
   - Go to your GitHub repository -> **Actions** tab.
   - Click on the running workflow to watch real-time build logs.

2. **Cloudflare Dashboard**:
   - Go to **Workers & Pages** -> **locato-web**.
   - View active deployments, custom domain setups, and analytics.
