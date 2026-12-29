import 'package:flutter/material.dart';
import 'package:locato/features/feed/domain/entities/feed_item.dart';
import 'package:locato/features/feed/presentation/widgets/daily_status_feed_card.dart';
import 'package:locato/features/products/presentation/widgets/discovery_product_card.dart';
import 'package:locato/features/reels/presentation/widgets/discovery_reel_card.dart';
import 'package:locato/features/services/presentation/widgets/discovery_service_card.dart';

class BlendedFeedItemCard extends StatelessWidget {
  final FeedItem item;

  const BlendedFeedItemCard({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    switch (item.itemType) {
      case FeedItemType.product:
        return DiscoveryProductCard(product: item.toNormalizedPayload());
      case FeedItemType.service:
        return DiscoveryServiceCard(service: item.toNormalizedPayload());
      case FeedItemType.reel:
        return DiscoveryReelCard(reel: item.toNormalizedPayload());
      case FeedItemType.dailyStatus:
        return DailyStatusFeedCard(item: item);
      case FeedItemType.unknown:
        return const SizedBox.shrink();
    }
  }
}
