import { test, expect } from '@playwright/test';

test.describe('Dhondoo To - Shell Navigation E2E Tests', () => {
  test('Explore Feed Tab Route', async ({ page }) => {
    await page.goto('/explore');
    await page.waitForTimeout(2000);
    expect(page.url()).toContain('/explore');
  });

  test('Reels Tab Route', async ({ page }) => {
    await page.goto('/reels');
    await page.waitForTimeout(2000);
    expect(page.url()).toContain('/reels');
  });

  test('Public Deep Link Route - Terms of Service', async ({ page }) => {
    await page.goto('/terms');
    await page.waitForTimeout(2000);
    expect(page.url()).toContain('/terms');
  });

  test('Public Deep Link Route - Privacy Policy', async ({ page }) => {
    await page.goto('/privacy');
    await page.waitForTimeout(2000);
    expect(page.url()).toContain('/privacy');
  });
});
