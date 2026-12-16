import { test, expect } from '@playwright/test';

test.describe('Dhondoo To - Core E2E Smoke & Discovery Tests', () => {
  test('HomePage & Explore Feed Title Loads', async ({ page }) => {
    await page.goto('/');

    // Verify Page Title contains Dhondoo To
    await expect(page).toHaveTitle(/Dhondoo To/i);

    // Allow Flutter Web canvas to render
    await page.waitForTimeout(3000);
  });

  test('Reels Page Navigation & Player', async ({ page }) => {
    await page.goto('/reels');
    await page.waitForTimeout(3000);

    // Verify URL
    expect(page.url()).toContain('/reels');
  });

  test('Account & Merchant Creation Entry', async ({ page }) => {
    await page.goto('/account');
    await page.waitForTimeout(2000);

    expect(page.url()).toContain('/account');
  });
});
