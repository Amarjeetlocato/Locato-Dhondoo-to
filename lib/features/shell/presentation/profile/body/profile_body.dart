import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/config/environment_config.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/features/customer_profile/presentation/widgets/profile_widgets.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/shop/presentation/widgets/business_header.dart';
import 'package:locato/l10n/app_localizations.dart';
import 'business_dashboard_widget.dart';
import 'your_reels_widget.dart';
import 'your_orders_widget.dart';
import 'create_receipt_widget.dart';
import 'your_products_widget.dart';
import 'your_services_widget.dart';
import '../footer/profile_footer.dart';

class ProfileBody extends StatelessWidget {
  final Map<String, dynamic> dashboard;
  final String topName;
  final String? validShopName;
  final String? logoUrl;
  final String? bannerUrl;
  final String phone;
  final String address;
  final bool hasShop;
  final List<Map<String, String>> parsedSocials;
  final VoidCallback onBannerTap;
  final VoidCallback onLogoTap;

  const ProfileBody({
    super.key,
    required this.dashboard,
    required this.topName,
    this.validShopName,
    this.logoUrl,
    this.bannerUrl,
    required this.phone,
    required this.address,
    required this.hasShop,
    required this.parsedSocials,
    required this.onBannerTap,
    required this.onLogoTap,
  });

  String? _clean(dynamic value) {
    if (value == null) return null;
    final s = value.toString();
    if (s.isEmpty || s == 'null') return null;
    return s;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    void openOwnerShopTab(WidgetRef ref, int tabIndex) {
      final liveDashboard =
          ref.read(shopkeeperDashboardControllerProvider).value ?? dashboard;
      final bId = _clean(liveDashboard['businessId']) ??
          _clean(liveDashboard['shopId']) ??
          _clean(liveDashboard['id']);

      if (bId != null && bId.isNotEmpty) {
        String tabQuery = 'reels';
        if (tabIndex == 1) tabQuery = 'products';
        if (tabIndex == 2) tabQuery = 'services';

        context.push('/business/$bId?tab=$tabQuery');
      } else {
        ModularLogic.validateShopOwnership(context, ref);
      }
    }

    return Consumer(
      builder: (context, ref, child) {
        final businessId = _clean(dashboard['businessId']);
        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BusinessHeader(
                name: topName,
                shopName: validShopName,
                logoUrl: logoUrl,
                bannerUrl: bannerUrl,
                slug: _clean(dashboard['slug']),
                phone: phone,
                address: address,
                latitude: (dashboard['latitude'] is num)
                    ? (dashboard['latitude'] as num).toDouble()
                    : double.tryParse(dashboard['latitude']?.toString() ?? ''),
                longitude: (dashboard['longitude'] is num)
                    ? (dashboard['longitude'] as num).toDouble()
                    : double.tryParse(dashboard['longitude']?.toString() ?? ''),
                isVerified: dashboard['isVerified'] == true ||
                    dashboard['verified'] == true ||
                    _clean(dashboard['verificationStatus'])?.toUpperCase() ==
                        'VERIFICATION_APPROVED' ||
                    _clean(dashboard['verificationStatus'])?.toUpperCase() ==
                        'APPROVED',
                verificationVideoUrl: _clean(dashboard['verificationVideoUrl']),
                shopId: businessId,
                dailyStatus: _clean(dashboard['dailyStatus'] ??
                    dashboard['statusText'] ??
                    dashboard['dailyStatusText']),
                onAddStatusTap: null,
                showQr: hasShop,
                onBannerTap: onBannerTap,
                onLogoTap: onLogoTap,
                onQrTap: hasShop && businessId != null
                    ? () => context.pushNamed(
                          'profile-qr',
                          extra: {
                            'name': validShopName ?? topName,
                            'shopId': businessId,
                            'slug': _clean(dashboard['slug']) ?? businessId,
                            'logoUrl': logoUrl,
                          },
                        )
                    : null,
              ),
              const SizedBox(height: 16),
              BusinessDashboardWidget(hasShop: hasShop),
              const Divider(thickness: 1, color: Color(0xFFEEEEEE)),
              YourReelsWidget(onTap: () => openOwnerShopTab(ref, 0)),
              const YourOrdersWidget(),
              CreateReceiptWidget(hasShop: hasShop),
              YourProductsWidget(onTap: () => openOwnerShopTab(ref, 1)),
              YourServicesWidget(onTap: () => openOwnerShopTab(ref, 2)),
              if (!EnvironmentConfig.isProduction)
                ProfileMenuItem(
                  icon: Icons.bug_report_outlined,
                  title: l10n.developerTools,
                  onTap: () => context.push(AppRoutes.devTools),
                ),
              ProfileFooter(
                socialLinks: parsedSocials,
                shopName: topName,
              ),
            ],
          ),
        );
      },
    );
  }
}
