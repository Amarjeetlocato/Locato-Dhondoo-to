# Production Docker Deployment Plan for Dhondoo To (Flutter Web)

Prepare the Flutter Web project for a robust, professional-grade production deployment. This plan covers Dockerization, Nginx orchestration, centralized configuration, and PWA optimizations.

## User Review Required

> [!IMPORTANT]
> **API Configuration**: All hardcoded URLs will be replaced by a centralized `EnvironmentConfig`. You MUST provide these during the build/deploy phase (e.g., via `--dart-define` or environment variables).
> [!WARNING]
> **Reverse Proxy**: This plan assumes the frontend will be accessible at `dhondoto.com` and APIs at `dhondoto.com/api`. If you prefer `api.dhondoto.com`, the Nginx configuration can be adjusted.
> [!NOTE]
> **Platform Banners**: I will implement a dismissible banner that prompts Android/iOS users to download the native app for a better experience.

## Proposed Changes

### [Component] Centralized Configuration & Versioning

#### [NEW] [environment_config.dart](file:///C:/Users/user/Downloads/loato/loato/lib/core/config/environment_config.dart)
*   **Compile-time Config**: Support `--dart-define` for `BASE_URL`, `WS_URL`, `VERSION`, `BUILD_NUMBER`, `GIT_COMMIT`.
*   **Default Fallbacks**: Provide sensible defaults for local development.

#### [MODIFY] [api_config.dart](file:///C:/Users/user/Downloads/loato/loato/lib/core/api/api_config.dart)
*   Refactor to use `EnvironmentConfig`.
*   Remove hardcoded `locato.publicvm.com` and `localhost` references.

#### [MODIFY] [settings_page.dart](file:///C:/Users/user/Downloads/loato/loato/lib/features/settings/presentation/pages/settings_page.dart)
*   Display version info (Version, Build, Commit) in the "About" section or footer.

### [Component] UI/UX Optimizations

#### [NEW] [platform_banner.dart](file:///C:/Users/user/Downloads/loato/loato/lib/core/widgets/platform_banner.dart)
*   Implement a dismissible banner for Android/iOS users when using the web app.
*   "Better experience in our Android app. [Download APK] [Continue in Browser]"

#### [NEW] [version_check_listener.dart](file:///C:/Users/user/Downloads/loato/loato/lib/core/widgets/version_check_listener.dart)
*   Logic to detect if a new version has been deployed (by checking a `version.json` file) and prompting the user to refresh.

### [Component] Docker & Nginx Orchestration

#### [NEW] [Dockerfile](file:///C:/Users/user/Downloads/loato/loato/Dockerfile)
*   **Multi-stage build**:
    1.  **Build Stage**: Flutter SDK image. Compiles web in release mode with optimizations.
    2.  **Production Stage**: Nginx:Alpine. Minimal footprint.
*   Copies `build/web` to Nginx html directory.

#### [NEW] [nginx.conf](file:///C:/Users/user/Downloads/loato/loato/nginx.conf)
*   **SPA Routing**: `try_files $uri $uri/ /index.html`.
*   **Compression**: Enable Gzip and Brotli (via Nginx modules if available, otherwise Gzip is primary).
*   **Caching**: Long-lived cache for assets, `no-cache` for `index.html` and `version.json`.
*   **Security Headers**: CSP (Content Security Policy), HSTS, X-Frame-Options, X-Content-Type-Options.
*   **Logging**: Access and Error logs configured for production visibility.

#### [NEW] [docker-compose.yml](file:///C:/Users/user/Downloads/loato/loato/docker-compose.yml)
*   Define `frontend` service.
*   **Healthcheck**: Verify Nginx is serving correctly.
*   **Restart Policy**: `unless-stopped`.
*   Connects to existing backend network.

### [Component] PWA Optimization

#### [MODIFY] [manifest.json](file:///C:/Users/user/Downloads/loato/loato/web/manifest.json)
*   Verify and tune theme colors, icons, and display mode for best PWA install experience.

### [Component] Cleanup

#### [NEW] [.dockerignore](file:///C:/Users/user/Downloads/loato/loato/.dockerignore)
*   Ignore non-web folders (`android`, `ios`, `test`, etc.) and `.dart_tool`.

## Future Deployment Strategy

> [!TIP]
> **VPS Deployment**: To deploy on a new VPS, simply clone the repo, create a `.env` file, and run `docker compose up -d`.
> **Reverse Proxy**: The setup is designed to work behind an external load balancer (Nginx/Traefik) or directly.

## Verification Plan

### Automated Tests
*   `flutter build web --release --dart-define=BASE_URL=https://dhondoto.com`
*   Docker build verification: `docker build -t dhondoto-web .`

### Manual Verification
*   **Deep Linking**: Refresh on `/explore` should not 404.
*   **PWA**: Verify install prompt appears on mobile Chrome.
*   **Platform Banner**: Appears on Android/iOS, dismissible.
*   **Version Update**: Manual trigger of "New version available" prompt.
*   **Compression**: Verify `Content-Encoding: gzip` in browser DevTools.
