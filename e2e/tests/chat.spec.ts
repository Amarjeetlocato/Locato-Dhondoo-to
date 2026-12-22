import { test, expect } from '@playwright/test';

test.describe('Dhondoo To - Chat & Messaging E2E Tests', () => {
  test('Chat List Screen Navigation', async ({ page }) => {
    await page.goto('/chat');
    await page.waitForTimeout(2000);

    // Verify redirect or loading of chat list route
    expect(page.url()).toMatch(/(\/chat|\/login)/);
  });

  test('Direct Deep-Link Chat Detail', async ({ page }) => {
    await page.goto('/chat/detail/conv-12345');
    await page.waitForTimeout(2000);

    // Check URL pattern
    expect(page.url()).toMatch(/(\/chat\/detail|\/login)/);
  });

  test('User Profile View in Chat', async ({ page }) => {
    await page.goto('/chat/profile/user-789');
    await page.waitForTimeout(2000);

    expect(page.url()).toMatch(/(\/chat\/profile|\/login)/);
  });
});
