import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/router/app_router.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/billing/presentation/pages/business_verification_info_page.dart';
import 'package:locato/features/business_verification/presentation/pages/verification_application_steps_page.dart';
import 'package:locato/features/business_verification/presentation/pages/verification_dashboard_page.dart';
import 'package:locato/features/business_verification/presentation/pages/verification_history_page.dart';
import 'package:locato/features/business_verification/presentation/pages/verification_video_upload_page.dart';
import 'package:locato/l10n/app_localizations.dart';

final List<RouteBase> verificationRoutes = [
  GoRoute(
    path: '${AppRoutes.account}/${AppRoutes.verifyBusiness}',
    name: 'verify-business',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) {
      final extra = state.extra as Map<String, dynamic>? ?? {};
      final businessId = extra['businessId']?.toString() ??
          extra['shopId']?.toString() ??
          state.uri.queryParameters['businessId'] ??
          '';
      final businessName = extra['businessName']?.toString() ??
          extra['shopName']?.toString() ??
          AppLocalizations.of(context)?.business ??
          'Business';
      return BusinessVerificationInfoPage(
        businessId: businessId,
        businessName: businessName,
        dashboard: extra,
      );
    },
  ),
  GoRoute(
    path: '${AppRoutes.account}/verification-video-upload',
    name: 'verification-video-upload',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) {
      final extra = state.extra as Map<String, dynamic>? ?? {};
      final businessId = extra['businessId']?.toString() ??
          extra['shopId']?.toString() ??
          state.uri.queryParameters['businessId'] ??
          '';
      final businessName = extra['businessName']?.toString() ??
          extra['shopName']?.toString() ??
          AppLocalizations.of(context)?.business ??
          'Business';
      return VerificationVideoUploadPage(
        businessId: businessId,
        businessName: businessName,
        dashboard: extra,
      );
    },
  ),
  GoRoute(
    path: '${AppRoutes.account}/application-steps',
    name: 'application-steps',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) {
      final extra = state.extra as Map<String, dynamic>? ?? {};
      final businessId = extra['businessId']?.toString() ??
          extra['shopId']?.toString() ??
          state.uri.queryParameters['businessId'] ??
          '';
      final businessName = extra['businessName']?.toString() ??
          extra['shopName']?.toString() ??
          AppLocalizations.of(context)?.business ??
          'Business';
      return VerificationApplicationStepsPage(
        businessId: businessId,
        businessName: businessName,
        dashboard: extra,
        paymentId: extra['paymentId']?.toString(),
      );
    },
  ),
  GoRoute(
    path: '${AppRoutes.account}/verification-history',
    name: 'verification-history',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) {
      final extra = state.extra as Map<String, dynamic>? ?? {};
      final businessId = extra['businessId']?.toString() ??
          extra['shopId']?.toString() ??
          state.uri.queryParameters['businessId'] ??
          '';
      final businessName = extra['businessName']?.toString() ??
          extra['shopName']?.toString() ??
          AppLocalizations.of(context)?.business ??
          'Business';
      return VerificationHistoryPage(
        businessId: businessId,
        businessName: businessName,
        dashboard: extra,
      );
    },
  ),
  GoRoute(
    path: '${AppRoutes.account}/${AppRoutes.verificationDashboard}',
    name: 'verification-dashboard',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) {
      final extra = state.extra as Map<String, dynamic>? ?? {};
      final businessId = extra['businessId']?.toString() ??
          extra['shopId']?.toString() ??
          state.uri.queryParameters['businessId'] ??
          '';
      final businessName = extra['businessName']?.toString() ??
          extra['shopName']?.toString() ??
          AppLocalizations.of(context)?.business ??
          'Business';
      return VerificationDashboardPage(
        businessId: businessId,
        businessName: businessName,
        applicationId: extra['applicationId']?.toString(),
      );
    },
  ),
];
