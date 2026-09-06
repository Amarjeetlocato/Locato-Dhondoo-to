# Production Docker Deployment Walkthrough: Dhondoo To

I have prepared the Flutter Web project for a professional production deployment. This includes Dockerization, Nginx orchestration, and a centralized configuration system.

## 🚀 Key Deliverables

### 1. Centralized Configuration Engine
Implemented `EnvironmentConfig` to handle all external parameters. No more hardcoded URLs or `localhost` references in the business logic.
- **File**: [environment_config.dart](file:///C:/Users/user/Downloads/loato/loato/lib/core/config/environment_config.dart)
- **Features**: Supports compile-time injection via `--dart-define` and provides defaults for local development.

### 2. Production Docker Orchestration
Created a multi-stage `Dockerfile` and `docker-compose.yml` for efficient and scalable hosting.
- **Stage 1**: Compiles Flutter Web in release mode with tree-shaking and optimizations.
- **Stage 2**: Serves the static assets via a hardened `nginx:alpine` image.
- **Healthchecks**: Integrated Docker healthchecks to monitor container status.

### 3. Hardened Nginx Configuration
A production-ready `nginx.conf` that solves common Flutter Web deployment issues:
- **SPA Routing**: Correctly handles deep links and browser refreshes without 404s.
- **Caching Strategy**: Long-lived caching for JS/CSS assets; zero caching for `index.html` and `version.json`.
- **Performance**: Gzip compression enabled for all text-based assets.
- **Security**: Added `X-Frame-Options`, `X-Content-Type-Options`, and `Referrer-Policy`.

### 4. Smart UI Enhancements
- **Platform Banner**: Automatically detects Android/iOS users on the web and suggests downloading the native app. [platform_banner.dart](file:///C:/Users/user/Downloads/loato/loato/lib/core/widgets/platform_banner.dart)
- **Update Detection**: Polls the server for new versions and prompts users to refresh if the app is updated. [version_check_listener.dart](file:///C:/Users/user/Downloads/loato/loato/lib/core/widgets/version_check_listener.dart)
- **Version Info**: Displays Version, Build, Commit, and Environment in the Settings page. [settings_page.dart](file:///C:/Users/user/Downloads/loato/loato/lib/features/settings/presentation/pages/settings_page.dart)

## 🛠️ How to Build and Deploy

### Local Build (Test)
```bash
flutter build web --release \
  --dart-define=API_URL=https://api.dhondoto.com \
  --dart-define=ENV=production
```

### Docker Build
```bash
docker build \
  --build-arg API_URL=https://api.dhondoto.com \
  --build-arg ENV=production \
  -t dhondoto-web .
```

### Docker Compose (Recommended)
1. Copy `.env.example` to `.env` and fill in your production values.
2. Run the stack:
```bash
docker compose up -d --build
```

## 📝 Future-Proof Strategy
This configuration is designed to be **immutable**. You can move the Docker image between servers or cloud providers (AWS, DigitalOcean, Azure) without changing the internal code. Simply update the environment variables in your CI/CD pipeline or `.env` file.

> [!TIP]
> **Reverse Proxy**: If deploying behind an external Nginx/Traefik, ensure it passes the `Upgrade` header for WebSockets and handles HSTS for HTTPS.

> [!IMPORTANT]
> **PWA Support**: The `manifest.json` is already configured. After deployment, your users can "Install" the app directly from Chrome on Android or Safari on iOS.
