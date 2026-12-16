import { test, expect } from '@playwright/test';

test.describe('Dhondoo To - Settings, Notifications & Legal E2E Tests', () => {
  test('Settings Page Route', async ({ page }) => {
    await page.goto('/settings');
    await page.waitForTimeout(2000);

    expect(page.url()).toMatch(/(\/settings|\/login)/);
  });

  test('Language Selection Screen', async ({ page }) => {
    await page.goto('/language-selection');
    await page.waitForTimeout(2000);

    expect(page.url()).toContain('/language-selection');
  });

  test('Notifications Screen Route', async ({ page }) => {
    await page.goto('/notifications');
    await page.waitForTimeout(2000);

    expect(page.url()).toMatch(/(\/notifications|\/login)/);
  });

  test('Activity Feed Screen Route', async ({ page }) => {
    await page.goto('/activity-feed');
    await page.waitForTimeout(2000);

    expect(page.url()).toMatch(/(\/activity-feed|\/login)/);
  });

  test('Terms of Service Legal Page', async ({ page }) => {
    await page.goto('/terms');
    await page.waitForTimeout(2000);

    expect(page.url()).toContain('/terms');
  });

  test('Privacy Policy Legal Page', async ({ page }) => {
    await page.goto('/privacy');
    await page.waitForTimeout(2000);

    expect(page.url()).toContain('/privacy');
  });
});
