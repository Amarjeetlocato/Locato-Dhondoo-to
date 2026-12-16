# Dhondoo To / Locato

Comprehensive multi-vendor hyper-local marketplace platform with automated Playwright E2E testing, Cloudflare Pages CDN deployment, and microservices architecture.

---

## 📚 Project & Operations Documentation

- 🚀 **[Cloudflare Deployment Guide](CLOUDFLARE_DEPLOYMENT.md)** - Zero-Touch CI/CD pipeline, global edge caching, and Cloudflare Pages setup.
- 📖 **[Kafka & Microservices Troubleshooting Guide](KAFKA_TROUBLESHOOTING.md)** - SASL/SCRAM authentication troubleshooting, live pod log streaming, and zero-downtime rolling update configuration.

---

## 🧪 Playwright End-to-End Test Suite (`e2e/`)

Run complete E2E pre-flight tests across all application routes and user journeys:

```bash
# Navigate to e2e directory
cd e2e

# Install dependencies
npm install

# Run full preflight test suite
npm run test:preflight

# Launch live headed browser test mode
npm run test:preflight:headed

# Launch interactive codegen recorder
npm run codegen
```

---

## 🛠️ Getting Started (Flutter Web & Mobile)

1. **Install Dependencies**:
   ```bash
   flutter pub get
   ```

2. **Run Application**:
   ```bash
   flutter run -d chrome
   ```

3. **Build Web Release**:
   ```bash
   flutter build web --release
   ```
