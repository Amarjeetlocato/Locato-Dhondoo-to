import { test, expect } from '@playwright/test';

test.describe('Dhondoo To - Cart, Orders & Shopping List E2E Tests', () => {
  test('Shopping Cart Page Route', async ({ page }) => {
    await page.goto('/cart');
    await page.waitForTimeout(2000);

    expect(page.url()).toMatch(/(\/cart|\/login)/);
  });

  test('Orders Page Route', async ({ page }) => {
    await page.goto('/orders');
    await page.waitForTimeout(2000);

    expect(page.url()).toMatch(/(\/orders|\/login)/);
  });

  test('Create Receipt Page', async ({ page }) => {
    await page.goto('/orders/create-receipt');
    await page.waitForTimeout(2000);

    expect(page.url()).toMatch(/(\/create-receipt|\/login)/);
  });

  test('Shopping List Manual Entry Route', async ({ page }) => {
    await page.goto('/shopping-list/manual');
    await page.waitForTimeout(2000);

    expect(page.url()).toContain('/shopping-list/manual');
  });

  test('Shopping List Review Page', async ({ page }) => {
    await page.goto('/shopping-list/review');
    await page.waitForTimeout(2000);

    expect(page.url()).toContain('/shopping-list/review');
  });

  test('Shopping List Results Page', async ({ page }) => {
    await page.goto('/shopping-list/results');
    await page.waitForTimeout(2000);

    expect(page.url()).toContain('/shopping-list/results');
  });
});
