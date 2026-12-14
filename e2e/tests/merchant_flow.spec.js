const { test, expect } = require('@playwright/test');



test('test', async ({ page }) => {
  await page.goto('https://development.locato-web.pages.dev/');
  await page.goto('https://development.locato-web.pages.dev/#/explore');
  await page.getByRole('button', { name: 'Create Shop Now' }).click();
  await page.getByRole('textbox', { name: 'EMAIL' }).click();
  await page.getByRole('textbox', { name: 'EMAIL' }).click();
  await page.getByRole('textbox', { name: 'EMAIL' }).fill('ck9010712@gmail.com');
  await page.getByRole('textbox', { name: 'EMAIL' }).press('ControlOrMeta+a');
  await page.getByRole('textbox', { name: 'EMAIL' }).press('ControlOrMeta+c');
  await page.getByRole('textbox', { name: 'PASSWORD' }).click();
  await page.getByRole('textbox', { name: 'PASSWORD' }).fill('ck9010712@gmail.com');
  await page.getByRole('button', { name: 'LOGIN' }).click();
  await page.goto('https://development.locato-web.pages.dev/#/explore');
  await page.getByRole('button', { name: 'Dhondoo To' }).press('ArrowLeft');
  await page.getByRole('tab', { name: 'Profile' }).click();
  await page.getByRole('button', { name: 'Create Business' }).click();
  await page.getByRole('button', { name: 'Upload Storefront Banner *' }).click();
  await page.getByRole('button', { name: 'Camera' }).click();
  await page.locator('#flt-semantic-node-201').click();
  await page.locator('flutter-view').click();
  await page.getByRole('button', { name: 'Crop & Confirm' }).click();
  await page.getByRole('textbox', { name: 'Shop *' }).click();
  await page.getByRole('textbox', { name: 'Shop *' }).fill('amar');
  await page.getByRole('textbox', { name: 'Mobile Number *' }).fill('748596125');
  await page.getByRole('button', { name: 'Business Type * Retail Store' }).click();
  await page.getByRole('menuitem', { name: 'Pharmacy / Medical' }).click();
  await page.getByRole('textbox', { name: 'Village *' }).click();
  await page.getByRole('textbox', { name: 'Village *' }).fill('chandpur');
  await page.getByRole('textbox', { name: 'Block *' }).click();
  await page.getByRole('textbox', { name: 'Block *' }).fill('katihar');
  await page.getByRole('textbox', { name: 'District *' }).click();
  await page.getByRole('textbox', { name: 'District *' }).fill('sameli');
  await page.getByRole('textbox', { name: 'State *' }).click();
  await page.getByRole('textbox', { name: 'State *' }).fill('bihar');
  await page.getByRole('textbox', { name: 'Pincode *' }).click();
  await page.getByRole('textbox', { name: 'Pincode *' }).fill('854101');
  await page.getByRole('button', { name: 'Refresh Live GPS Refresh Live' }).click();
  await page.getByRole('button', { name: 'Pinpoint Shop on Map (' }).click();
  await page.getByRole('textbox', { name: 'Type 6-digit pincode, city or' }).click();
  await page.getByRole('textbox', { name: 'Type 6-digit pincode, city or' }).fill('854101');
  await page.locator('flutter-view').press('Enter');
  await page.getByRole('region', { name: 'Dialog' }).getByRole('textbox', { name: 'Type 6-digit pincode, city or' }).click();
  await page.getByRole('region', { name: 'Dialog' }).getByRole('textbox', { name: 'Type 6-digit pincode, city or' }).press('Enter');
  await page.getByRole('region', { name: 'Dialog' }).getByRole('textbox', { name: 'Type 6-digit pincode, city or' }).click();
  await page.getByRole('region', { name: 'Dialog' }).getByRole('textbox', { name: 'Type 6-digit pincode, city or' }).fill('854104');
  await page.getByRole('region', { name: 'Dialog' }).getByRole('textbox', { name: 'Type 6-digit pincode, city or' }).press('Enter');
  await page.getByRole('button', { name: 'Use This Exact Shop Pin' }).click();
  await page.getByRole('button', { name: 'Create Shop' }).click();
  await page.getByRole('button', { name: 'Create Shop' }).click();
  await page.getByRole('button', { name: 'Create Shop' }).click();
  await page.getByRole('button', { name: 'Create Shop' }).click({
    clickCount: 4
  });
  await page.getByRole('button', { name: 'Create Shop' }).click();
  await page.locator('flutter-view').click({
    button: 'right'
  });
  await page.getByRole('button', { name: 'Create Shop' }).click();
  await page.getByRole('button', { name: 'Create Shop' }).dblclick();
  await page.getByRole('button', { name: 'Create Shop' }).click();
  await page.getByRole('button', { name: 'Create Shop' }).click();
  await page.getByRole('button', { name: 'Create Shop' }).click();
  await page.getByRole('button', { name: 'Create Shop' }).dblclick();
  await page.getByRole('button', { name: 'Create Shop' }).click({
    clickCount: 3
  });
  await page.getByRole('button', { name: 'Create Shop' }).click();
  await page.getByRole('button', { name: 'Create Shop' }).click();
  await page.getByRole('button', { name: 'Create Shop' }).click();
  await page.getByRole('button', { name: 'Create Shop' }).click({
    clickCount: 5
  });
  await page.getByRole('button', { name: 'Create Shop' }).click();
  await page.getByRole('button', { name: 'Shop Location & Address' }).click();
  await page.getByLabel('Type 6-digit pincode, city or').click();
  await page.getByRole('checkbox', { name: '📮 Enter Pincode' }).click();
  await page.getByRole('textbox', { name: 'e.g. 110001 or Jaipur' }).fill('854101');
  await page.getByRole('textbox', { name: 'e.g. 110001 or Jaipur' }).press('Enter');
});
test.use({
  geolocation: { latitude: 25.5341275, longitude: 87.2537972 },
  permissions: ['geolocation'],
});

test('Merchant Full Lifecycle Flow', async ({ page }) => {
  // Navigate to application
  await page.goto('https://development.locato-web.pages.dev/');

  // Paste Playwright Codegen recorded merchant steps here
});
