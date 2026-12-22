import { test, expect } from '@playwright/test';

test.describe('Dhondoo To - Developer Tools & Diagnostics E2E Tests', () => {
  test('Developer Tools Main Dashboard', async ({ page }) => {
    await page.goto('/dev');
    await page.waitForTimeout(2000);

    expect(page.url()).toMatch(/(\/dev|\/login)/);
  });

  test('Diagnostics Tool Screen', async ({ page }) => {
    await page.goto('/dev/diagnostics');
    await page.waitForTimeout(2000);

    expect(page.url()).toMatch(/(\/dev\/diagnostics|\/login)/);
  });

  test('Location Test Diagnostic Route', async ({ page }) => {
    await page.goto('/dev/location-test');
    await page.waitForTimeout(2000);

    expect(page.url()).toMatch(/(\/dev\/location-test|\/login)/);
  });
});
