const { test, expect } = require('@playwright/test');

/**
 * Flow 2: Customer Commerce Loop E2E Spec
 * Target Coordinates: Lat 25.5341275, Lng +87.2537972
 *
 * Live Codegen Target File.
 * Record with: npm run codegen
 * Paste live recorded steps below:
 */
test.use({
  geolocation: { latitude: 25.5341275, longitude: 87.2537972 },
  permissions: ['geolocation'],
});

test('Customer Commerce Loop Flow', async ({ page }) => {
  // Navigate to application
  await page.goto('http://localhost:8090/#/explore');

  // Paste Playwright Codegen recorded customer steps here
});
