import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'firebase_options.dart';
import 'core/config/environment_config.dart';
import 'core/router/app_router.dart';
import 'core/utils/auto_semantics.dart';
import 'core/widgets/auth_expiration_listener.dart';
import 'core/widgets/server_status_banner.dart';
import 'features/forms/common/form_storage_cleaner_service.dart';
import 'features/notifications/notification/presentation/widgets/notification_initializer.dart';
import 'features/notifications/services/firebase_notification_service.dart';
import 'features/shop/data/repositories/shop_repository_impl.dart';
import 'core/services/crash_reporter.dart';
import 'core/widgets/crash_recovery_wrapper.dart';
import 'core/media/services/media_picker_service.dart';
import 'package:locato/l10n/app_localizations.dart';
import 'core/localization/locale_provider.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/platform_banner.dart';
import 'core/widgets/version_check_listener.dart';
import 'core/widgets/smart_app_install_banner.dart';

void main() async {
  runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized();
    MediaPickerService.configure();

    try {
      final prefs = await SharedPreferences.getInstance();
      final savedVersion = prefs.getString('last_run_version');
      const currentVersion = EnvironmentConfig.appVersion;

      if (savedVersion != currentVersion) {
        debugPrint(
            '🚀 [APP UPDATE] Version $currentVersion Installed! Wiping stale caches...');
        ShopRepositoryImpl.clearAllCaches();
        await FormStorageCleanerService.clearAllFormDrafts();
        await prefs.setString('last_run_version', currentVersion);
      }
    } catch (e) {
      debugPrint('⚠️ [APP UPDATE] Version cache check error: $e');
    }

    if (AutoSemantics.isEnabled) {
      SemanticsBinding.instance.ensureSemantics();
    }

    try {
      await Firebase.initializeApp(
          options: DefaultFirebaseOptions.currentPlatform);
      if (!kIsWeb) {
        FirebaseMessaging.onBackgroundMessage(
            firebaseMessagingBackgroundHandler);
      }
    } catch (e) {
      debugPrint('⚠️ Firebase initializeApp error: $e');
    }
    runApp(const ProviderScope(child: LocatoApp()));
  }, (error, stackTrace) {
    CrashReporter.report(
      errorType: "APP_CRASH",
      errorMessage: error.toString(),
      stackTrace: stackTrace.toString(),
      screenName: "Global",
    );
  });
}

class LocatoApp extends ConsumerWidget {
  const LocatoApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final locale = ref.watch(localeProvider);

    return MaterialApp.router(
      title: 'Dhondoo To',
      restorationScopeId: 'dhondoo_to_root',
      debugShowCheckedModeBanner: false,
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
      scrollBehavior: const MaterialScrollBehavior().copyWith(
        scrollbars: false,
      ),
      theme: AppTheme.lightTheme,
      builder: (context, child) {
        if (child == null) return const SizedBox.shrink();
        return SmartAppInstallBanner(
          child: PlatformBanner(
            child: VersionCheckListener(
              child: ServerStatusBanner(
                child: AuthExpirationListener(
                  child: CrashRecoveryWrapper(
                    child: NotificationInitializer(child: child),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
