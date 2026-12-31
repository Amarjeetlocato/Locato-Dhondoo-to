import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/config/environment_config.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/router/active_tab_provider.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/features/feed/domain/entities/feed_item.dart';
import 'package:locato/features/products/presentation/widgets/discovery_product_card.dart';
import 'package:locato/features/services/presentation/widgets/discovery_service_card.dart';
import 'package:locato/features/reels/presentation/controllers/reels_controller.dart';
import 'package:locato/features/reels/presentation/widgets/daily_status_reel_item_widget.dart';
import 'package:locato/features/reels/presentation/widgets/reel_info_overlay.dart';
import 'package:locato/features/reels/presentation/widgets/video_feed_widget.dart';

class ReelBody extends ConsumerStatefulWidget {
  final String? initialReelId;

  const ReelBody({
    super.key,
    this.initialReelId,
  });

  @override
  ConsumerState<ReelBody> createState() => _ReelBodyState();
}

class _ReelBodyState extends ConsumerState<ReelBody> {
  late PageController _pageController;
  int _currentIndex = 0;
  String? _lastAutoScrolledReelId;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void didUpdateWidget(covariant ReelBody oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialReelId != widget.initialReelId) {
      _lastAutoScrolledReelId = null;
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _scrollToInitialReel(List<dynamic> items) {
    final targetId = widget.initialReelId;
    if (targetId != null &&
        targetId.isNotEmpty &&
        _lastAutoScrolledReelId != targetId &&
        items.isNotEmpty) {
      final index = items.indexWhere((r) {
        if (r is Reel) return r.id == targetId;
        if (r is FeedItem)
          return r.feedItemId == targetId || r.payload['reelId'] == targetId;
        if (r is Map) return (r['id'] ?? r['reelId']).toString() == targetId;
        return false;
      });
      if (index != -1) {
        _lastAutoScrolledReelId = targetId;
        if (index != _currentIndex) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && _pageController.hasClients) {
              _pageController.jumpToPage(index);
              setState(() => _currentIndex = index);
            }
          });
        }
      }
    }
  }

  Reel? _extractReel(dynamic item) {
    if (item is Reel) return item;
    if (item is FeedItem) {
      if (item.payload is Map) {
        try {
          return Reel.fromJson(Map<String, dynamic>.from(item.payload));
        } catch (_) {}
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final feedAsync = ref.watch(blendedReelsFeedProvider);
    final activeTab = ref.watch(activeTabProvider);
    final isReelsTabActive = activeTab == 1;
    final l10n = context.l10n;
    final theme = Theme.of(context);

    feedAsync.whenData(_scrollToInitialReel);

    return feedAsync.when(
      data: (items) {
        if (items.isEmpty) {
          return Center(
            child: GrowthHookWidget(
              text: l10n.promoteWithReels,
              buttonLabel: l10n.addReel,
              youtubeUrl: EnvironmentConfig.youtubeReelsFeedGuide,
              onButtonPressed: () {
                if (!ModularLogic.checkAuthOrLogin(context, ref)) return;
                if (!ModularLogic.validateShopOwnership(
                  context,
                  ref,
                  guideUrl: EnvironmentConfig.youtubeAddReelGuide,
                )) {
                  return;
                }
                context.push('${AppRoutes.account}/${AppRoutes.addReel}');
              },
            ),
          );
        }
        return PageView.builder(
          controller: _pageController,
          scrollDirection: Axis.vertical,
          itemCount: items.length,
          onPageChanged: _onPageChanged,
          itemBuilder: (context, index) {
            final rawItem = items[index];
            final isCurrentVisible = _currentIndex == index && isReelsTabActive;

            if (rawItem is FeedItem) {
              if (rawItem.itemType == FeedItemType.dailyStatus) {
                return DailyStatusReelItemWidget(
                  item: rawItem,
                  isVisible: isCurrentVisible,
                );
              }
              if (rawItem.itemType == FeedItemType.product) {
                return Container(
                  color: Colors.black,
                  alignment: Alignment.center,
                  padding: const EdgeInsets.fromLTRB(16, 80, 16, 40),
                  child: SingleChildScrollView(
                    child: DiscoveryProductCard(
                      product: rawItem.toNormalizedPayload(),
                    ),
                  ),
                );
              }
              if (rawItem.itemType == FeedItemType.service) {
                return Container(
                  color: Colors.black,
                  alignment: Alignment.center,
                  padding: const EdgeInsets.fromLTRB(16, 80, 16, 40),
                  child: SingleChildScrollView(
                    child: DiscoveryServiceCard(
                      service: rawItem.toNormalizedPayload(),
                    ),
                  ),
                );
              }
            }

            final reel = _extractReel(rawItem);
            if (reel != null) {
              return Stack(
                children: [
                  VideoFeedWidget(
                    reel: reel,
                    isVisible: isCurrentVisible,
                  ),
                  ReelInfoOverlay(
                    reel: reel,
                    onFollow: () {},
                  ),
                ],
              );
            }

            return const SizedBox.shrink();
          },
        );
      },
      loading: () => Center(
          child: CircularProgressIndicator(color: theme.colorScheme.primary)),
      error: (err, stack) => Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            EnvironmentConfig.isProduction
                ? l10n.somethingWentWrong
                : '${l10n.somethingWentWrong}: $err',
            textAlign: TextAlign.center,
            style: TextStyle(color: theme.colorScheme.error),
          ),
        ),
      ),
    );
  }
}
