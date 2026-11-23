import 'package:flutter/foundation.dart';

class EnvironmentConfig {
  // --- Compile-time constants injected via --dart-define or --dart-define-from-file ---
  
  static String get apiUrl {
    const rawUrl = String.fromEnvironment(
      'API_URL',
      defaultValue: 'https://api.dhondooto.com',
    );
    if (rawUrl.isEmpty || rawUrl.contains('gateway.local') || rawUrl.contains('localhost') || rawUrl.contains('127.0.0.1')) {
      if (kReleaseMode || isProduction) {
        return 'https://api.dhondooto.com';
      }
    }
    if (kIsWeb) {
      final host = Uri.base.host;
      if (host.isNotEmpty && host != 'localhost' && host != '127.0.0.1') {
        final parsed = Uri.tryParse(rawUrl);
        if (parsed != null && (parsed.host == 'localhost' || parsed.host == '127.0.0.1' || parsed.host == 'gateway.local')) {
          return 'https://api.dhondooto.com';
        }
      }
    }
    return rawUrl;
  }

  static String get wsUrl {
    const rawWs = String.fromEnvironment(
      'WS_URL',
      defaultValue: 'wss://api.dhondooto.com/ws',
    );
    var url = rawWs;
    if (url.isEmpty || url.contains('localhost') || url.contains('127.0.0.1')) {
      if (kReleaseMode || isProduction) {
        url = 'wss://api.dhondooto.com/ws';
      }
    }
    if (kIsWeb) {
      final host = Uri.base.host;
      if (host.isNotEmpty && host != 'localhost' && host != '127.0.0.1') {
        final parsed = Uri.tryParse(url);
        if (parsed != null && (parsed.host == 'localhost' || parsed.host == '127.0.0.1' || parsed.host == 'gateway.local')) {
          url = 'wss://api.dhondooto.com/ws';
        }
      }
    }
    if (!url.endsWith('/ws') && !url.endsWith('/ws/')) {
      url = '$url/ws';
    }
    return url;
  }

  static String get webUrl {
    const rawWebUrl = String.fromEnvironment(
      'WEB_URL',
      defaultValue: 'https://dhondooto.com',
    );
    if (kIsWeb) {
      final origin = Uri.base.origin;
      if (origin.isNotEmpty && !origin.contains('localhost') && !origin.contains('127.0.0.1')) {
        return origin;
      }
    }
    return rawWebUrl;
  }

  static const String environment = String.fromEnvironment(
    'ENV',
    defaultValue: kReleaseMode ? 'production' : 'development',
  );

  static const String razorpayKeyId = String.fromEnvironment(
    'RAZORPAY_KEY_ID',
    defaultValue: '',
  );

  // --- Media & Cloudflare R2 Storage Config ---
  static String get mediaApiUrl {
    const rawUrl = String.fromEnvironment(
      'MEDIA_API_URL',
      defaultValue: 'https://dhondooto-media-api.dhondooto.workers.dev',
    );
    return rawUrl;
  }

  static const String mediaCdnUrl = String.fromEnvironment(
    'MEDIA_CDN_URL',
    defaultValue: 'https://media.dhondooto.com',
  );

  static const String mediaApiToken = String.fromEnvironment(
    'MEDIA_API_TOKEN',
    defaultValue: 'dhondooto_media_secret_token',
  );



  static const String appVersion = String.fromEnvironment(
    'APP_VERSION',
    defaultValue: '1.0.0',
  );

  static const String buildNumber = String.fromEnvironment(
    'BUILD_NUMBER',
    defaultValue: '1',
  );

  static const String gitCommit = String.fromEnvironment(
    'GIT_COMMIT',
    defaultValue: 'unknown',
  );

  static const String buildDate = String.fromEnvironment(
    'BUILD_DATE',
    defaultValue: 'unknown',
  );

  // --- 22 YouTube Guide URLs Loaded from config/app_config.json ---

  // Auth & Onboarding
  static const String youtubeLoginGuide = String.fromEnvironment(
    'YOUTUBE_LOGIN_GUIDE',
    defaultValue: 'https://youtube.com/@whoami-amarjeet',
  );
  static const String youtubeRegisterGuide = String.fromEnvironment(
    'YOUTUBE_REGISTER_GUIDE',
    defaultValue: 'https://youtube.com/@whoami-amarjeet',
  );
  static const String youtubeForgotPasswordGuide = String.fromEnvironment(
    'YOUTUBE_FORGOT_PASSWORD_GUIDE',
    defaultValue: 'https://youtube.com/@whoami-amarjeet',
  );

  // Local Discovery & Shopping
  static const String youtubeExploreGuide = String.fromEnvironment(
    'YOUTUBE_EXPLORE_GUIDE',
    defaultValue: 'https://youtube.com/@whoami-amarjeet',
  );
  static const String youtubeProductDetailGuide = String.fromEnvironment(
    'YOUTUBE_PRODUCT_DETAIL_GUIDE',
    defaultValue: 'https://youtube.com/@whoami-amarjeet',
  );
  static const String youtubeServiceDetailGuide = String.fromEnvironment(
    'YOUTUBE_SERVICE_DETAIL_GUIDE',
    defaultValue: 'https://youtube.com/@whoami-amarjeet',
  );
  static const String youtubePublicShopGuide = String.fromEnvironment(
    'YOUTUBE_PUBLIC_SHOP_GUIDE',
    defaultValue: 'https://youtube.com/@whoami-amarjeet',
  );
  static const String youtubeShoppingListGuide = String.fromEnvironment(
    'YOUTUBE_SHOPPING_LIST_GUIDE',
    defaultValue: 'https://youtube.com/@whoami-amarjeet',
  );

  // Merchant & Shopkeeper Management
  static const String youtubeCreateShopGuide = String.fromEnvironment(
    'YOUTUBE_CREATE_SHOP_GUIDE',
    defaultValue: 'https://youtube.com/@whoami-amarjeet',
  );
  static const String youtubeMyShopGuide = String.fromEnvironment(
    'YOUTUBE_MY_SHOP_GUIDE',
    defaultValue: 'https://youtube.com/@whoami-amarjeet',
  );
  static const String youtubeAddProductGuide = String.fromEnvironment(
    'YOUTUBE_ADD_PRODUCT_GUIDE',
    defaultValue: 'https://youtube.com/@whoami-amarjeet',
  );
  static const String youtubeAddServiceGuide = String.fromEnvironment(
    'YOUTUBE_ADD_SERVICE_GUIDE',
    defaultValue: 'https://youtube.com/@whoami-amarjeet',
  );
  static const String youtubeAddReelGuide = String.fromEnvironment(
    'YOUTUBE_ADD_REEL_GUIDE',
    defaultValue: 'https://youtube.com/@whoami-amarjeet',
  );
  static const String youtubeAnalyticsGuide = String.fromEnvironment(
    'YOUTUBE_ANALYTICS_GUIDE',
    defaultValue: 'https://youtube.com/@whoami-amarjeet',
  );
  static const String youtubeProfileQrGuide = String.fromEnvironment(
    'YOUTUBE_PROFILE_QR_GUIDE',
    defaultValue: 'https://youtube.com/@whoami-amarjeet',
  );

  // Social, Reels & Chat
  static const String youtubeReelsFeedGuide = String.fromEnvironment(
    'YOUTUBE_REELS_FEED_GUIDE',
    defaultValue: 'https://youtube.com/@whoami-amarjeet',
  );
  static const String youtubeChatListGuide = String.fromEnvironment(
    'YOUTUBE_CHAT_LIST_GUIDE',
    defaultValue: 'https://youtube.com/@whoami-amarjeet',
  );
  static const String youtubeChatConversationGuide = String.fromEnvironment(
    'YOUTUBE_CHAT_CONVERSATION_GUIDE',
    defaultValue: 'https://youtube.com/@whoami-amarjeet',
  );

  // Cart, Orders & Account
  static const String youtubeCartGuide = String.fromEnvironment(
    'YOUTUBE_CART_GUIDE',
    defaultValue: 'https://youtube.com/@whoami-amarjeet',
  );
  static const String youtubeOrdersGuide = String.fromEnvironment(
    'YOUTUBE_ORDERS_GUIDE',
    defaultValue: 'https://youtube.com/@whoami-amarjeet',
  );
  static const String youtubeNotificationsGuide = String.fromEnvironment(
    'YOUTUBE_NOTIFICATIONS_GUIDE',
    defaultValue: 'https://youtube.com/@whoami-amarjeet',
  );
  static const String youtubeSettingsGuide = String.fromEnvironment(
    'YOUTUBE_SETTINGS_GUIDE',
    defaultValue: 'https://youtube.com/@whoami-amarjeet',
  );

  static bool get isProduction => environment == 'production';
  static bool get isStaging => environment == 'staging';
  static bool get isDevelopment => environment == 'development';
}
