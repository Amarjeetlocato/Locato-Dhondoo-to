# Disabled Features Tracker & Notes

This document keeps track of all features/components that are temporarily disabled during active development, along with instructions on why they were disabled and how to re-enable them later.

---

## 📋 List of Temporarily Disabled Features

### 1. 🚀 Deployment Version Check Banner (`VersionCheckListener`)
* **Status:** 🔴 DISABLED (Temporarily)
* **Date Disabled:** Current Session
* **Reason:**
  * While developing locally on Chrome / Web (`localhost`), `/version.json` is not served by the local Flutter dev server.
  * This was triggering a red error banner `Diagnostic Failure: Invalid version response` at the bottom of the screen.
  * Tapping the close `(X)` button was re-triggering update checks, making the banner reappear immediately.
* **Files Modified:**
  * [`lib/core/widgets/version_check_listener.dart`](file:///C:/Users/abhi7/OneDrive/Desktop/AMar/dhondoo/Locato-Dhondoo-to/lib/core/widgets/version_check_listener.dart)
  * [`lib/core/services/deployment_version_service.dart`](file:///C:/Users/abhi7/OneDrive/Desktop/AMar/dhondoo/Locato-Dhondoo-to/lib/core/services/deployment_version_service.dart)
* **How to Re-Enable Later:**
  1. Open [`lib/core/widgets/version_check_listener.dart`](file:///C:/Users/abhi7/OneDrive/Desktop/AMar/dhondoo/Locato-Dhondoo-to/lib/core/widgets/version_check_listener.dart).
  2. Change `static const bool isEnabled = false;` to `static const bool isEnabled = true;`.
  3. Save the file. The version update banner will be re-enabled for production app & website releases.

---
