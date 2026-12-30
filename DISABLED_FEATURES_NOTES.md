# Disabled Features Tracker & Notes

This document keeps track of all features/components that are temporarily disabled during active development, along with instructions on why they were disabled and how to re-enable them later.

---

## 🟢 Aligned & Enabled Services

### 🚀 Deployment Version Check Banner (`VersionCheckListener`)
* **Status:** 🟢 RE-ENABLED & ACTIVE
* **File:** [`lib/core/widgets/version_check_listener.dart`](file:///C:/Users/abhi7/OneDrive/Desktop/AMar/dhondoo/Locato-Dhondoo-to/lib/core/widgets/version_check_listener.dart)
* **Details:** `static const bool isEnabled = true;` has been set to re-enable the deployment version update banner listener.

---

### 🏪 Business & Customer Profile Media / Daily Status Integration
* **Status:** 🟢 ALIGNED & ACTIVE
* **Backend Module:** `shop-service` (`Dhondoo-To---Backend`)
* **Features:**
  * `businessLogoUrl` & `bannerUrl` exact field mapping in `CreateBusinessRequestDTO`, `UpdateBusinessRequestDTO`, `BusinessResponseDTO`, `PublicBusinessResponse`, `BusinessSummaryDTO`, `FeedItemDTO`, and `ShopPreviewModel`.
  * `logoUrl` & `customerBannerUrl` exact field mapping in `CreateCustomerProfileRequestDTO`, `UpdateCustomerProfileRequestDTO`, `CustomerProfileResponseDTO`, `CustomerProfileSummaryDTO`.
  * Daily Status endpoints: `GET /api/businesses/{businessId}/daily-status`, `GET /api/public/businesses/{slug}/daily-status`, and `DELETE /api/businesses/{businessId}/daily-status`.
