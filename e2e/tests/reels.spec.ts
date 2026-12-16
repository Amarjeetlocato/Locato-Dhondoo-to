import { test, expect } from '@playwright/test';

test.describe('Dhondoo To - Reels & Video Media E2E Tests', () => {
  test('Reels Feed Route', async ({ page }) => {
    await page.goto('/reels');
    await page.waitForTimeout(2500);
    expect(page.url()).toContain('/reels');
  });

  test('Public Reel Deep Link (/reel/:id)', async ({ page }) => {
    await page.goto('/reel/test-reel-789');
    await page.waitForTimeout(2500);
    expect(page.url()).toContain('/reel/test-reel-789');
  });

  test('Reel Query Parameter Deep Link (/reels?reelId=abc)', async ({ page }) => {
    await page.goto('/reels?reelId=reel-xyz');
    await page.waitForTimeout(2500);
    expect(page.url()).toContain('reelId=reel-xyz');
  });
});
