# Notification Pipeline Audit Report

This report identifies the root causes preventing rich notifications from being rendered in the Locato app.

## Root Cause Analysis

### 1. Incomplete Background Handler (CRITICAL)
The `firebaseMessagingBackgroundHandler` in `firebase_notification_service.dart` currently only logs the incoming message. It does **not** invoke Awesome Notifications.
- **Effect:** When the app is in the background or terminated, only the default Android system notification is shown (if a `notification` payload exists) or nothing is shown (if it's a `data`-only payload).

### 2. Missing Rich Layout Logic
The `showNotification` method in `AwesomeNotificationService` only supports `BigPicture` and `Default` layouts.
- **Effect:** Chat notifications do not use `Messaging` layout, and avatars (large icons) are not being set separately from the main banner image.

### 3. Image Key Mismatches
The image URL parsing logic only looks for a few keys and assigns them all to `bigPicture`.
- **Effect:** Avatars/Shop logos should be mapped to `largeIcon`, while banners/product images should be mapped to `bigPicture`.

### 4. FCM Payload Type
If FCM sends a `notification` block, the Android system automatically intercepts and displays a simple notification before the app's code can process it for rich rendering.
- **Effect:** This often leads to duplicate notifications or the "simple" one overriding the rich one.

---

## Technical Findings

| Component | Status | Finding |
| :--- | :--- | :--- |
| **AndroidManifest.xml** | ✅ OK | All Awesome Notification receivers are correctly registered. |
| **Notification Channels** | ✅ OK | Channels are initialized with correct importance levels. |
| **Background Handler** | ❌ BROKEN | `firebaseMessagingBackgroundHandler` lacks the call to `AwesomeNotifications().createNotification`. |
| **Foreground Handler** | ⚠️ PARTIAL | Shows rich notifications but doesn't differentiate between `largeIcon` and `bigPicture`. |
| **Action Buttons** | ⚠️ PARTIAL | Parsing exists but buttons might not show if layout is forced to `Default`. |
| **Image URLs** | ❌ INCOMPLETE | Does not map `senderAvatar` or `shopLogo` to `largeIcon`. |
| **Payload Integrity** | ❓ UNKNOWN | Complete raw payload audit is missing; visibility into backend field names is low. |
| **Isolate Isolation** | ❌ RISKY | Background isolate may lack access to singleton services needed for rich building. |

---

## Action Plan

1.  **Enhance Background Handler:** Update `firebaseMessagingBackgroundHandler` to parse the payload and call Awesome Notifications directly.
2.  **Refactor `showNotification`:** Add support for `largeIcon`, `bigPicture`, and different `NotificationLayout` types (e.g., `Messaging`).
3.  **Comprehensive Payload Parsing:** Implement a robust parser that identifies `type` (CHAT, ORDER, etc.) and maps keys like `avatar`, `logo`, `thumbnail` to the correct UI fields.
4.  **Safeguard Implementation:** Add a warning if a `notification` block is detected in FCM, as it will cause the Android system to override our rich UI.
5.  **Multi-Stage Debug Logging:** Add detailed logs at every step:
    - `[FCM] Raw Data Received`
    - `[FCM] Notification Block Detected (Warning)`
    - `[FCM] Type Detected: {type}`
    - `[Awesome] Selected Layout: {layout}`
    - `[Awesome] Actions Count: {count}`
    - `[Awesome] Downloading Image: {url}`
    - `[Awesome] Image Download Success/Fail`
    - `[Background] Handler Started/Completed`
