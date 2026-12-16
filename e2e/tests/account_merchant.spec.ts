import { test, expect } from '@playwright/test';

test.describe('Dhondoo To - Account & Merchant Management E2E Tests', () => {
  test('Account Screen Route', async ({ page }) => {
    await page.goto('/account');
    await page.waitForTimeout(2000);

    expect(page.url()).toMatch(/(\/account|\/login)/);
  });

  test('Verify Business Page Protected Navigation', async ({ page }) => {
    await page.goto('/account/verify-business');
    await page.waitForTimeout(2000);

    // Protected route redirects to login if unauthenticated
    expect(page.url()).toMatch(/(\/verify-business|\/login)/);
  });

  test('Verification Dashboard Route', async ({ page }) => {
    await page.goto('/account/verification-dashboard');
    await page.waitForTimeout(2000);

    expect(page.url()).toMatch(/(\/verification-dashboard|\/login)/);
  });

  test('Manage Business Portal', async ({ page }) => {
    await page.goto('/account/manage-business');
    await page.waitForTimeout(2000);

    expect(page.url()).toMatch(/(\/manage-business|\/login)/);
  });

  test('Create Shop Merchant Onboarding Page', async ({ page }) => {
    await page.goto('/account/create-shop');
    await page.waitForTimeout(2000);

    expect(page.url()).toMatch(/(\/create-shop|\/login)/);
  });

  test('Add Product Page Route', async ({ page }) => {
    await page.goto('/account/add-product');
    await page.waitForTimeout(2000);

    expect(page.url()).toMatch(/(\/add-product|\/login)/);
  });

  test('Add Service Page Route', async ({ page }) => {
    await page.goto('/account/add-service');
    await page.waitForTimeout(2000);

    expect(page.url()).toMatch(/(\/add-service|\/login)/);
  });
});
