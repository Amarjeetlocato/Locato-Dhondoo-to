import 'package:go_router/go_router.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/legal/presentation/pages/privacy_policy_page.dart';
import 'package:locato/features/legal/presentation/pages/terms_of_service_page.dart';
import 'package:locato/features/settings/presentation/pages/help_support_page.dart';
import 'package:locato/features/settings/presentation/pages/language_selection_screen.dart';
import 'package:locato/features/settings/presentation/pages/settings_page.dart';
import 'package:locato/features/shopping_list/presentation/pages/list_manual_entry_page.dart';
import 'package:locato/features/shopping_list/presentation/pages/list_review_page.dart';
import 'package:locato/features/shopping_list/presentation/pages/list_search_results_page.dart';

final List<RouteBase> settingsAndLegalRoutes = [
  GoRoute(
    path: AppRoutes.settings,
    name: 'settings',
    builder: (context, state) => const SettingsPage(),
  ),
  GoRoute(
    path: AppRoutes.terms,
    name: 'terms-of-service',
    builder: (context, state) => const TermsOfServicePage(),
  ),
  GoRoute(
    path: '/terms-of-service',
    redirect: (context, state) => AppRoutes.terms,
  ),
  GoRoute(
    path: AppRoutes.privacy,
    name: 'privacy-policy',
    builder: (context, state) => const PrivacyPolicyPage(),
  ),
  GoRoute(
    path: '/privacy-policy',
    redirect: (context, state) => AppRoutes.privacy,
  ),
  GoRoute(
    path: AppRoutes.languageSelection,
    name: 'language-selection',
    builder: (context, state) => const LanguageSelectionScreen(),
  ),
  GoRoute(
    path: AppRoutes.helpSupport,
    name: 'help-support',
    builder: (context, state) => const HelpSupportPage(),
  ),
  GoRoute(
    path: AppRoutes.shoppingListManual,
    name: 'shopping-list-manual',
    builder: (context, state) => const ListManualEntryPage(),
  ),
  GoRoute(
    path: AppRoutes.shoppingListReview,
    name: 'shopping-list-review',
    builder: (context, state) => const ListReviewPage(),
  ),
  GoRoute(
    path: AppRoutes.shoppingListResults,
    name: 'shopping-list-results',
    builder: (context, state) => const ListSearchResultsPage(),
  ),
];
