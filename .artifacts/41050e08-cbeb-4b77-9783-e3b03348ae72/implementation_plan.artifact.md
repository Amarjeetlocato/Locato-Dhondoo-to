# Implementation Plan - Global App Localization & Branding Update

This plan outlines the steps to localize all hardcoded user-facing strings in the app and update the branding from "Locato" to "Dhondoo To".

## User Review Required

> [!IMPORTANT]
> - **Branding:** "Locato" will be replaced with "Dhondoo To" in all user-facing strings.
> - **Technical Terms:** UPI, GPay, PhonePe, Paytm, GST, OTP, GPS, etc., will remain in English/Latin.
> - **Developer Tools:** Files like `cloudinary_test_screen.dart` and `developer_tools_page.dart` will NOT be localized as per instructions.
> - **Translations:** New strings will be added to `app_en.arb` first, then translated into 12 Indian languages (as, bn, gu, hi, kn, ml, mr, or, pa, ta, te, ur).

## Proposed Changes

The work is divided into 6 phases. Each phase will involve identifying hardcoded strings, adding them to `app_en.arb`, and updating the code to use `context.l10n`.

### Phase 1: Core UI & Global Components
#### [MODIFY] [platform_banner.dart](file:///C:/Users/abhi7/OneDrive/Desktop/AMar/dhondoo/Locato-Dhondoo-to/lib/core/widgets/platform_banner.dart)
#### [MODIFY] [server_status_banner.dart](file:///C:/Users/abhi7/OneDrive/Desktop/AMar/dhondoo/Locato-Dhondoo-to/lib/core/widgets/server_status_banner.dart)
#### [MODIFY] [version_check_listener.dart](file:///C:/Users/abhi7/OneDrive/Desktop/AMar/dhondoo/Locato-Dhondoo-to/lib/core/widgets/version_check_listener.dart)
#### [MODIFY] [exact_location_picker_sheet.dart](file:///C:/Users/abhi7/OneDrive/Desktop/AMar/dhondoo/Locato-Dhondoo-to/lib/core/widgets/exact_location_picker_sheet.dart)
#### [MODIFY] [modular_components.dart](file:///C:/Users/abhi7/OneDrive/Desktop/AMar/dhondoo/Locato-Dhondoo-to/lib/core/widgets/modular_components.dart)
#### [MODIFY] [modular_location_selector.dart](file:///C:/Users/abhi7/OneDrive/Desktop/AMar/dhondoo/Locato-Dhondoo-to/lib/core/widgets/modular_location_selector.dart)
#### [MODIFY] [interactive_square_cropper_dialog.dart](file:///C:/Users/abhi7/OneDrive/Desktop/AMar/dhondoo/Locato-Dhondoo-to/lib/core/widgets/interactive_square_cropper_dialog.dart)
#### [MODIFY] [web_camera_screen.dart](file:///C:/Users/abhi7/OneDrive/Desktop/AMar/dhondoo/Locato-Dhondoo-to/lib/core/media/camera/web_camera_screen.dart)
#### [MODIFY] [startup_service.dart](file:///C:/Users/abhi7/OneDrive/Desktop/AMar/dhondoo/Locato-Dhondoo-to/lib/features/splash/services/startup_service.dart)
#### [MODIFY] [splash_screen.dart](file:///C:/Users/abhi7/OneDrive/Desktop/AMar/dhondoo/Locato-Dhondoo-to/lib/features/splash/presentation/screens/splash_screen.dart)
#### [MODIFY] [geocoding_service.dart](file:///C:/Users/abhi7/OneDrive/Desktop/AMar/dhondoo/Locato-Dhondoo-to/lib/core/services/geocoding_service.dart)
#### [MODIFY] [error_translator.dart](file:///C:/Users/abhi7/OneDrive/Desktop/AMar/dhondoo/Locato-Dhondoo-to/lib/core/error/error_translator.dart)

### Phase 2: Auth, Settings, Chat, Cart & Social
Localization of registration, settings, language selection, cart, and chat pages.

### Phase 3: Shop & Business Management
Localization of business creation, product/service management, reels, and account pages.

### Phase 4: Orders & Verification
Localization of orders, receipts, tracking, billing, and verification pages.

### Phase 5: Notifications & Services
Localization of notification channel names and fallback messages.

### Phase 6: ARB Translation & Verification
- Sync all new keys to 12 language ARB files.
- Run `flutter gen-l10n`.
- Verify no untranslated messages remain.

## Verification Plan

### Automated Tests
- `flutter gen-l10n` to ensure all keys are correctly generated.
- `flutter analyze` to check for any broken references.
- Check `lib/l10n/untranslated.json` to ensure it's empty.

### Manual Verification
- Visual inspection of localized strings in the app (if possible via previews or screenshots).
- Grep for `Text('` and `Text("` to ensure no UI strings are left hardcoded.
