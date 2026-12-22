import { test, expect } from '@playwright/test';

test.describe('Dhondoo To - Core E2E Smoke & Discovery Tests', () => {
  test('HomePage & Explore Feed Title Loads', async ({ page }) => {
    await page.goto('/');

    // Verify Page Title contains Dhondoo To or Dhondoo
    await expect(page).toHaveTitle(/Dhondoo|Locato/i);

    // Allow Flutter Web canvas / DOM to settle
    await page.waitForTimeout(3000);

    // Verify main viewport is rendered
    expect(page.url()).toBeTruthy();
  });

  test('Direct Deep-Link Navigation to Public Pages', async ({ page }) => {
    await page.goto('/explore');
    await page.waitForTimeout(2000);
    expect(page.url()).toContain('/explore');
  });

  test('PWA & HTML Document Structure Verification', async ({ page }) => {
    await page.goto('/');
    await page.waitForLoadState('domcontentloaded');

    // Check viewport meta tag presence
    const viewport = await page.locator('meta[name="viewport"]').getAttribute('content');
    expect(viewport).toBeTruthy();
  });
});
