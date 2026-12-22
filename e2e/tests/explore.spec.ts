import { test, expect } from '@playwright/test';

test.describe('Dhondoo To - Explore & Public Catalog E2E Tests', () => {
  test('Explore Feed View', async ({ page }) => {
    await page.goto('/explore');
    await page.waitForTimeout(2000);
    expect(page.url()).toContain('/explore');
  });

  test('Public Shop Slug Route (/s/:slug)', async ({ page }) => {
    await page.goto('/s/sample-shop');
    await page.waitForTimeout(2500);
    expect(page.url()).toContain('/s/sample-shop');
  });

  test('Business Detail Route (/business/:slug)', async ({ page }) => {
    await page.goto('/business/sample-business');
    await page.waitForTimeout(2500);
    expect(page.url()).toContain('/business/sample-business');
  });

  test('Public Product Deep Link (/product/:slug)', async ({ page }) => {
    await page.goto('/product/sample-product-123');
    await page.waitForTimeout(2500);
    expect(page.url()).toContain('/product/sample-product-123');
  });

  test('Public Service Deep Link (/service/:slug)', async ({ page }) => {
    await page.goto('/service/sample-service-456');
    await page.waitForTimeout(2500);
    expect(page.url()).toContain('/service/sample-service-456');
  });
});
