const { defineConfig, devices } = require('@playwright/test');

/**
 * Playwright E2E Test Suite Configuration for Locato Dhondoo
 *
 * Configured specifically for Flutter Web Semantics (`flt-semantics-identifier`)
 * and connected ADB Android / Mobile browser devices.
 */
module.exports = defineConfig({
  testDir: './tests',
  fullyParallel: false,
  forbidOnly: !!process.env.CI,
  retries: process.env.CI ? 2 : 0,
  workers: 1,
  reporter: [
    ['html', { outputFolder: 'reports/html-report', open: 'never' }],
    ['json', { outputFile: 'reports/test-results.json' }],
    ['list']
  ],
  use: {
    baseURL: process.env.WEB_URL || 'http://localhost:8090',
    // 🔥 Flutter Web Semantics locator integration for getByTestId()
    testIdAttribute: 'flt-semantics-identifier',
    geolocation: { latitude: 25.5341275, longitude: 87.2537972 },
    permissions: ['geolocation'],
    headless: !!process.env.CI,
    viewport: { width: 1280, height: 720 },
    ignoreHTTPSErrors: true,
    trace: 'retain-on-failure',
    screenshot: 'only-on-failure',
    video: 'retain-on-failure',
    actionTimeout: 15000,
    navigationTimeout: 30000,
  },
  projects: [
    {
      name: 'chromium',
      use: { ...devices['Desktop Chrome'] },
    },
    {
      name: 'mobile-chrome',
      use: { ...devices['Pixel 7'] },
    },
  ],
});
