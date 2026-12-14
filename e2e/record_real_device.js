const { _android: android } = require('playwright');

/**
 * Real Physical ADB Device Live Codegen & Inspector Script
 *
 * Launches Chrome ONLY on your real physical phone screen,
 * and opens the Playwright Inspector code window on PC (NO Desktop Chrome).
 */

const HOSTED_URL = process.env.WEB_URL || 'https://development.locato-web.pages.dev/#/explore';

(async () => {
  console.log('📱 Connecting to real physical ADB Android device via USB...');

  try {
    const devices = await android.devices();
    if (!devices || devices.length === 0) {
      console.error('❌ No real ADB device found!');
      console.error('👉 Make sure your Android phone is plugged in via USB cable and USB Debugging is ON.');
      process.exit(1);
    }

    const device = devices[0];
    console.log(`✅ Connected to Real Phone: ${device.model()} (Serial: ${device.serial()})`);

    // Force close background Chrome on physical phone
    await device.shell('am force-stop com.android.chrome').catch(() => {});

    console.log(`🚀 Launching Chrome ON REAL PHONE ONLY: ${HOSTED_URL}`);

    // Launch Chrome ON THE REAL PHYSICAL PHONE via Playwright Android API
    const context = await device.launchBrowser({
      pkg: 'com.android.chrome',
      commandLineArgs: [
        '--no-first-run',
        '--no-default-browser-check',
        '--disable-fre',
      ],
    });

    // 🔥 Set Exact Target Coordinates (Lat: 25.5341275, Lng: 87.2537972)
    await context.grantPermissions(['geolocation']).catch(() => {});
    await context.setGeolocation({ latitude: 25.5341275, longitude: 87.2537972 }).catch(() => {});

    const page = await context.newPage();

    console.log('🌐 Loading Live Hosted App on Real Phone Screen...');
    await page.goto(HOSTED_URL);

    console.log('\n======================================================');
    console.log('🎥 PLAYWRIGHT LIVE INSPECTOR OPENED!');
    console.log('👉 Perform taps and interactions directly on your REAL PHONE SCREEN.');
    console.log('👉 Playwright Inspector on PC will generate getByTestId locators live!');
    console.log('======================================================\n');

    // Pause opens ONLY the Playwright Code Inspector window (NO Laptop Chrome Browser!)
    await page.pause();

    await context.close();
    await device.close();
  } catch (err) {
    console.error('❌ Real Device Error:', err.message);
  }
})();
