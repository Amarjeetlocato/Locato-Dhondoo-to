# --- STAGE 1: Build Flutter Web ---
FROM debian:latest AS build-env

# Install dependencies
RUN apt-get update && apt-get install -y \
    curl git unzip xz-utils zip libglu1-mesa \
    && rm -rf /var/lib/apt/lists/*

# Clone Flutter SDK
RUN git clone https://github.com/flutter/flutter.git /usr/local/flutter
ENV PATH="/usr/local/flutter/bin:/usr/local/flutter/bin/cache/dart-sdk/bin:${PATH}"

# Switch to stable channel and warm up
RUN flutter channel stable && flutter upgrade && flutter doctor

# Copy project files
WORKDIR /app
COPY . .

# Build Arguments for compile-time configuration
ARG API_URL="https://api.dhondooto.com"
ARG WS_URL="wss://api.dhondooto.com"
ARG ENV="production"
ARG APP_VERSION="1.0.0"
ARG BUILD_NUMBER="1"
ARG GIT_COMMIT="unknown"
ARG BUILD_DATE="unknown"

# Build Flutter Web in release mode
RUN flutter build web --release \
    --dart-define=API_URL=$API_URL \
    --dart-define=WS_URL=$WS_URL \
    --dart-define=ENV=$ENV \
    --dart-define=APP_VERSION=$APP_VERSION \
    --dart-define=BUILD_NUMBER=$BUILD_NUMBER \
    --dart-define=GIT_COMMIT=$GIT_COMMIT \
    --dart-define=BUILD_DATE="$BUILD_DATE"

# Generate version.json for runtime update detection
RUN echo "{\"version\": \"$APP_VERSION\", \"buildNumber\": \"$BUILD_NUMBER\", \"gitCommit\": \"$GIT_COMMIT\", \"buildDate\": \"$BUILD_DATE\"}" > build/web/version.json

# --- STAGE 2: Production Environment ---
FROM nginx:alpine

# Copy custom Nginx configuration
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copy build files from Stage 1
COPY --from=build-env /app/build/web /usr/share/nginx/html

# Healthcheck
HEALTHCHECK --interval=30s --timeout=10s --retries=3 \
    CMD wget -qO- http://localhost || exit 1

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
