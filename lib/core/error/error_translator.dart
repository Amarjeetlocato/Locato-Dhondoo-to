import 'package:flutter/widgets.dart';
import 'package:locato/core/config/environment_config.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

class ErrorTranslator {
  static String translate(BuildContext context, String errorCode) {
    final l10n = context.l10n;
    final trimmed = errorCode.trim();

    // In Production environment, sanitize technical stack traces or backend internal error dumps
    if (EnvironmentConfig.isProduction) {
      if (trimmed.startsWith('SERVER_ERROR_') ||
          _isTechnicalOrRawBackendError(trimmed)) {
        return l10n.somethingWentWrong;
      }
    }

    switch (trimmed) {
      case 'USER_NOT_FOUND':
        return l10n.errorUserNotFound;
      case 'INVALID_CREDENTIALS':
        return l10n.errorInvalidCredentials;
      case 'EMAIL_ALREADY_EXISTS':
        return l10n.errorEmailExists;
      case 'WEAK_PASSWORD':
        return l10n.errorWeakPassword;
      case 'PERMISSION_DENIED':
        return l10n.errorPermissionDenied;
      case 'NOT_FOUND':
        return l10n.errorNotFound;
      case 'INTERNAL_SERVER_ERROR':
        return l10n.somethingWentWrong;
      case 'INVALID_OTP':
        return l10n.errorInvalidOtp;
      case 'SHOP_CLOSED':
        return l10n.errorShopClosed;
      case 'PRODUCT_OUT_OF_STOCK':
        return l10n.errorOutOfStock;
      case 'NETWORK_ERROR':
      case 'CONNECTION_ERROR':
        return l10n.errorConnection;
      case 'TIMEOUT_ERROR':
        return l10n.errorTimeout;
      case 'SERVER_OFFLINE':
        return l10n.errorServerOffline;
      case 'UNAUTHORIZED':
        return l10n.errorUnauthorized;
      case 'COULD_NOT_GET_LOCATION':
        return l10n.couldNotGetLocation;
      case 'STARTUP_NO_INTERNET':
        return l10n.startupNoInternet;
      case 'USER_NOT_LOGGED_IN':
        return l10n.userNotLoggedIn;
      case 'SHOP_ID_REQUIRED_UPDATE_ORDER':
        return l10n.shopIdRequiredUpdateOrder;
      case 'INVALID_RESPONSE_FORMAT':
        return l10n.invalidResponseFormat;
      case 'OTP_VERIFICATION_FAILED':
        return l10n.otpVerificationFailed;
      case 'FAILED_TO_SEND_OTP':
        return l10n.failedToSendOtp;
      case 'PASSWORD_RESET_FAILED':
        return l10n.passwordResetFailed;
      case 'GOOGLE_USER_DETAILS_FAILED':
        return l10n.googleUserDetailsFailed;
      case 'FIREBASE_ID_TOKEN_FAILED':
        return l10n.firebaseIdTokenFailed;
      case 'GOOGLE_AUTH_FAILED':
        return l10n.googleAuthFailed;
      case 'FAILED_TO_CHANGE_EMAIL':
        return l10n.failedToChangeEmail;
      case 'FAILED_TO_DELETE_ACCOUNT':
        return l10n.failedToDeleteAccount;
      case 'GUIDELINES_REQUIRED':
        return l10n.guidelinesRequiredError;
      case 'LIMIT_REACHED':
      case 'DAILY_LIMIT_EXCEEDED':
      case 'POSTING_LIMIT_REACHED':
      case 'FREE_TIER_LIMIT_REACHED':
      case 'SUBSCRIPTION_REQUIRED':
        return 'Limit reached for your current plan. Please subscribe to unlock unlimited creation.';
      case 'PAYMENT_FAILED_CANCELLED':
        return l10n.paymentFailedCancelledError;
      case 'PAYMENT_INIT_FAILED':
        return l10n.paymentInitFailedError;
      case 'DOCUMENT_UPLOAD_FAILED':
        return l10n.documentUploadFailedError;
      case 'VIDEO_SUBMISSION_FAILED':
        return l10n.videoSubmissionFailedError;
      case 'LOGIN_FAILED':
        return l10n.loginFailed;
      case 'REGISTRATION_FAILED':
        return l10n.registrationFailed;
      case 'ORDER_FAILED':
        return l10n.orderFailed;
      case 'FAILED_TO_SAVE_PRODUCT':
        return l10n.failedToSaveProduct;
      case 'FAILED_TO_SAVE_SERVICE':
        return l10n.failedToSaveService;
      case 'FAILED_TO_POST_REEL':
        return l10n.failedToPostReel;
      default:
        if (EnvironmentConfig.isProduction) {
          // If it's not a recognized user-friendly code in Production, show somethingWentWrong
          if (!trimmed.contains(' ') ||
              _isTechnicalOrRawBackendError(trimmed)) {
            return l10n.somethingWentWrong;
          }
        }
        if (trimmed.contains(' ')) return trimmed;
        return l10n.somethingWentWrong;
    }
  }

  static bool _isTechnicalOrRawBackendError(String msg) {
    final lower = msg.toLowerCase();
    return lower.contains('exception') ||
        lower.contains('nullpointer') ||
        lower.contains('sqlstate') ||
        lower.contains('psqlexception') ||
        lower.contains('jdbc') ||
        lower.contains('hibernate') ||
        lower.contains('springframework') ||
        lower.contains('internal server error') ||
        lower.contains('stack trace') ||
        lower.contains('syntax error') ||
        lower.contains('java.lang') ||
        lower.contains('org.postgresql') ||
        lower.contains('500 internal') ||
        lower.contains('bad response') ||
        lower.contains('dioexception') ||
        lower.contains('com.whoami');
  }
}
