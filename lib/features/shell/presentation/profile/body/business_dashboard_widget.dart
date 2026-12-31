import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/config/environment_config.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/core/utils/auto_semantics.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/features/shell/presentation/special/validation/create_shop_platform_validator.dart';

class BusinessDashboardWidget extends StatelessWidget {
  final bool hasShop;

  const BusinessDashboardWidget({
    super.key,
    required this.hasShop,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;

    if (hasShop) {
      return Row(
        children: [
          Expanded(
            child: AutoSemantics(
              label: 'manage_business_button',
              isButton: true,
              child: OutlinedButton(
                onPressed: () {
                  context.pushNamed(AppRoutes.manageBusiness);
                },
                style: OutlinedButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
                  side: BorderSide(
                      color:
                          theme.colorScheme.onSurface.withValues(alpha: 0.1)),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
                child: Text(
                  l10n.manageBusiness,
                  style: TextStyle(
                    color: theme.colorScheme.onSurface,
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ),
          if (!EnvironmentConfig.isProduction) ...[
            const SizedBox(width: 6),
            Expanded(
              child: OutlinedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(context.l10n.analyticsBetaNotice),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
                style: OutlinedButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
                  side: BorderSide(
                      color:
                          theme.colorScheme.onSurface.withValues(alpha: 0.1)),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
                child: Text(
                  l10n.analytics,
                  style: TextStyle(
                    color: theme.colorScheme.onSurface,
                    fontSize: 11,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ],
      );
    }

    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () {
          if (!CreateShopPlatformValidator.validateMobileForShopCreation(
              context)) {
            return;
          }
          context.push('${AppRoutes.account}/${AppRoutes.createShop}');
        },
        style: OutlinedButton.styleFrom(
          side: BorderSide(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.1)),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text(
          l10n.createBusiness,
          style: TextStyle(
              color: theme.colorScheme.onSurface, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
