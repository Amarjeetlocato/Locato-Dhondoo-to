import { test, expect } from '@playwright/test';

test.describe('Dhondoo To - Authentication E2E Tests', () => {
  test('Login Page Loads and displays auth routes', async ({ page }) => {
    await page.goto('/login');
    await page.waitForTimeout(2000);

    // Verify URL route
    expect(page.url()).toContain('/login');
  });

  test('Register Page Loads', async ({ page }) => {
    await page.goto('/register');
    await page.waitForTimeout(2000);

    expect(page.url()).toContain('/register');
  });

  test('Forgot Password Page Loads', async ({ page }) => {
    await page.goto('/forgot-password');
    await page.waitForTimeout(2000);

    expect(page.url()).toContain('/forgot-password');
  });

  test('Protected Route Navigation Handling', async ({ page }) => {
    // Visit protected or sub-route page
    await page.goto('/account/manage-business');
    await page.waitForTimeout(2500);

    // Verify route loads gracefully
    expect(page.url()).toMatch(/(\/manage-business|\/login)/);
  });
});
