# Instructions

- Following Playwright test failed.
- Explain why, be concise, respect Playwright best practices.
- Provide a snippet of code with the fix, if possible.

# Test info

- Name: merchant_flow.spec.js >> test
- Location: tests\merchant_flow.spec.js:5:1

# Error details

```
Test timeout of 30000ms exceeded.
```

```
Error: locator.click: Test timeout of 30000ms exceeded.
Call log:
  - waiting for getByRole('button', { name: 'Create Business' })

```

# Page snapshot

```yaml
- generic [ref=e2] [cursor=pointer]:
  - generic:
    - generic:
      - generic:
        - generic:
          - generic:
            - generic:
              - generic:
                - button "Dhondoo To" [ref=e3]
                - button "scanner" [ref=e4]
                - button "Nearby Location nearby" [ref=e5]
                - button "Shopping Cart" [ref=e6]
                - button "Notifications" [ref=e7]
                - button [ref=e8]
                - button "Location off — Tap to pick area or pincode Set Area" [ref=e9]
                - button "Set Area / Pincode" [ref=e10]
                - button [ref=e11]
                - generic:
                  - group:
                    - button "ALL" [ref=e12]
                    - button "SHOPS" [ref=e13]
                    - button "PRODUCTS" [ref=e14]
                    - button "REELS" [ref=e15]
                    - button "SERVICES" [ref=e16]
                - generic:
                  - group:
                    - generic [ref=e17]: "Radius:"
                    - button "1km" [ref=e18]
                    - button "2km" [ref=e19]
                    - button "3km" [ref=e20]
                    - button "5km" [ref=e21]
                    - button "10km" [ref=e22]
                    - button "100km (Max)" [ref=e23]
                - generic:
                  - group:
                    - generic [ref=e24]: NearBy Shops
                    - generic:
                      - group:
                        - group "Shop" [ref=e25]:
                          - button "Show menu" [ref=e27]
                          - generic [ref=e28]:
                            - group:
                              - generic [ref=e29]: Dhondoo
                            - group:
                              - generic [ref=e30]: "1"
                              - generic [ref=e31]: < 10 m
                              - generic [ref=e32]: Open
                        - group "Shop" [ref=e33]:
                          - button "Show menu" [ref=e35]
                          - generic [ref=e36]:
                            - group:
                              - generic [ref=e37]: amar
                            - group:
                              - generic [ref=e38]: "0"
                              - generic [ref=e39]: < 10 m
                              - generic [ref=e40]: Open
                    - group "Reel hjkk" [ref=e41]:
                      - button "Show menu" [ref=e43]
                      - group:
                        - generic [ref=e45]: Dhondoo
                      - group:
                        - generic [ref=e46]: "1"
                        - generic [ref=e47]: < 10 m
                        - generic [ref=e48]: Open
                - button [ref=e49]
            - tablist:
              - tab "Explore" [selected] [ref=e50]
              - tab "Reels" [ref=e51]
              - tab "Chat" [ref=e52]
              - tab "Profile" [active] [ref=e53]
```

# Test source

```ts
  1  | const { test, expect } = require('@playwright/test');
  2  | 
  3  | 
  4  | 
  5  | test('test', async ({ page }) => {
  6  |   await page.goto('https://development.locato-web.pages.dev/');
  7  |   await page.goto('https://development.locato-web.pages.dev/#/explore');
  8  |   await page.getByRole('button', { name: 'Create Shop Now' }).click();
  9  |   await page.getByRole('textbox', { name: 'EMAIL' }).click();
  10 |   await page.getByRole('textbox', { name: 'EMAIL' }).click();
  11 |   await page.getByRole('textbox', { name: 'EMAIL' }).fill('ck9010712@gmail.com');
  12 |   await page.getByRole('textbox', { name: 'EMAIL' }).press('ControlOrMeta+a');
  13 |   await page.getByRole('textbox', { name: 'EMAIL' }).press('ControlOrMeta+c');
  14 |   await page.getByRole('textbox', { name: 'PASSWORD' }).click();
  15 |   await page.getByRole('textbox', { name: 'PASSWORD' }).fill('ck9010712@gmail.com');
  16 |   await page.getByRole('button', { name: 'LOGIN' }).click();
  17 |   await page.goto('https://development.locato-web.pages.dev/#/explore');
  18 |   await page.getByRole('button', { name: 'Dhondoo To' }).press('ArrowLeft');
  19 |   await page.getByRole('tab', { name: 'Profile' }).click();
> 20 |   await page.getByRole('button', { name: 'Create Business' }).click();
     |                                                               ^ Error: locator.click: Test timeout of 30000ms exceeded.
  21 |   await page.getByRole('button', { name: 'Upload Storefront Banner *' }).click();
  22 |   await page.getByRole('button', { name: 'Camera' }).click();
  23 |   await page.locator('#flt-semantic-node-201').click();
  24 |   await page.locator('flutter-view').click();
  25 |   await page.getByRole('button', { name: 'Crop & Confirm' }).click();
  26 |   await page.getByRole('textbox', { name: 'Shop *' }).click();
  27 |   await page.getByRole('textbox', { name: 'Shop *' }).fill('amar');
  28 |   await page.getByRole('textbox', { name: 'Mobile Number *' }).fill('748596125');
  29 |   await page.getByRole('button', { name: 'Business Type * Retail Store' }).click();
  30 |   await page.getByRole('menuitem', { name: 'Pharmacy / Medical' }).click();
  31 |   await page.getByRole('textbox', { name: 'Village *' }).click();
  32 |   await page.getByRole('textbox', { name: 'Village *' }).fill('chandpur');
  33 |   await page.getByRole('textbox', { name: 'Block *' }).click();
  34 |   await page.getByRole('textbox', { name: 'Block *' }).fill('katihar');
  35 |   await page.getByRole('textbox', { name: 'District *' }).click();
  36 |   await page.getByRole('textbox', { name: 'District *' }).fill('sameli');
  37 |   await page.getByRole('textbox', { name: 'State *' }).click();
  38 |   await page.getByRole('textbox', { name: 'State *' }).fill('bihar');
  39 |   await page.getByRole('textbox', { name: 'Pincode *' }).click();
  40 |   await page.getByRole('textbox', { name: 'Pincode *' }).fill('854101');
  41 |   await page.getByRole('button', { name: 'Refresh Live GPS Refresh Live' }).click();
  42 |   await page.getByRole('button', { name: 'Pinpoint Shop on Map (' }).click();
  43 |   await page.getByRole('textbox', { name: 'Type 6-digit pincode, city or' }).click();
  44 |   await page.getByRole('textbox', { name: 'Type 6-digit pincode, city or' }).fill('854101');
  45 |   await page.locator('flutter-view').press('Enter');
  46 |   await page.getByRole('region', { name: 'Dialog' }).getByRole('textbox', { name: 'Type 6-digit pincode, city or' }).click();
  47 |   await page.getByRole('region', { name: 'Dialog' }).getByRole('textbox', { name: 'Type 6-digit pincode, city or' }).press('Enter');
  48 |   await page.getByRole('region', { name: 'Dialog' }).getByRole('textbox', { name: 'Type 6-digit pincode, city or' }).click();
  49 |   await page.getByRole('region', { name: 'Dialog' }).getByRole('textbox', { name: 'Type 6-digit pincode, city or' }).fill('854104');
  50 |   await page.getByRole('region', { name: 'Dialog' }).getByRole('textbox', { name: 'Type 6-digit pincode, city or' }).press('Enter');
  51 |   await page.getByRole('button', { name: 'Use This Exact Shop Pin' }).click();
  52 |   await page.getByRole('button', { name: 'Create Shop' }).click();
  53 |   await page.getByRole('button', { name: 'Create Shop' }).click();
  54 |   await page.getByRole('button', { name: 'Create Shop' }).click();
  55 |   await page.getByRole('button', { name: 'Create Shop' }).click({
  56 |     clickCount: 4
  57 |   });
  58 |   await page.getByRole('button', { name: 'Create Shop' }).click();
  59 |   await page.locator('flutter-view').click({
  60 |     button: 'right'
  61 |   });
  62 |   await page.getByRole('button', { name: 'Create Shop' }).click();
  63 |   await page.getByRole('button', { name: 'Create Shop' }).dblclick();
  64 |   await page.getByRole('button', { name: 'Create Shop' }).click();
  65 |   await page.getByRole('button', { name: 'Create Shop' }).click();
  66 |   await page.getByRole('button', { name: 'Create Shop' }).click();
  67 |   await page.getByRole('button', { name: 'Create Shop' }).dblclick();
  68 |   await page.getByRole('button', { name: 'Create Shop' }).click({
  69 |     clickCount: 3
  70 |   });
  71 |   await page.getByRole('button', { name: 'Create Shop' }).click();
  72 |   await page.getByRole('button', { name: 'Create Shop' }).click();
  73 |   await page.getByRole('button', { name: 'Create Shop' }).click();
  74 |   await page.getByRole('button', { name: 'Create Shop' }).click({
  75 |     clickCount: 5
  76 |   });
  77 |   await page.getByRole('button', { name: 'Create Shop' }).click();
  78 |   await page.getByRole('button', { name: 'Shop Location & Address' }).click();
  79 |   await page.getByLabel('Type 6-digit pincode, city or').click();
  80 |   await page.getByRole('checkbox', { name: '📮 Enter Pincode' }).click();
  81 |   await page.getByRole('textbox', { name: 'e.g. 110001 or Jaipur' }).fill('854101');
  82 |   await page.getByRole('textbox', { name: 'e.g. 110001 or Jaipur' }).press('Enter');
  83 | });
  84 | test.use({
  85 |   geolocation: { latitude: 25.5341275, longitude: 87.2537972 },
  86 |   permissions: ['geolocation'],
  87 | });
  88 | 
  89 | test('Merchant Full Lifecycle Flow', async ({ page }) => {
  90 |   // Navigate to application
  91 |   await page.goto('https://development.locato-web.pages.dev/');
  92 | 
  93 |   // Paste Playwright Codegen recorded merchant steps here
  94 | });
  95 | 
```