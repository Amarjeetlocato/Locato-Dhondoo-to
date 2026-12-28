import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/config/environment_config.dart';
import 'package:locato/core/router/active_tab_provider.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/features/reels/domain/entities/reel.dart';
import 'package:locato/features/reels/presentation/controllers/reels_controller.dart';
import 'package:locato/features/reels/presentation/widgets/video_feed_widget.dart';
import 'package:locato/features/reels/presentation/widgets/reel_info_overlay.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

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

  void _scrollToInitialReel(List<dynamic> reels) {
    final targetId = widget.initialReelId;
    if (targetId != null &&
        targetId.isNotEmpty &&
        _lastAutoScrolledReelId != targetId &&
        reels.isNotEmpty) {
      final index = reels.indexWhere((r) {
        if (r is Reel) return r.id == targetId;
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

  @override
  Widget build(BuildContext context) {
    final reelsAsync = ref.watch(reelsControllerProvider);
    final activeTab = ref.watch(activeTabProvider);
    final isReelsTabActive = activeTab == 1;
    final l10n = context.l10n;
    final theme = Theme.of(context);

    reelsAsync.whenData(_scrollToInitialReel);

    return reelsAsync.when(
      data: (reels) {
        if (reels.isEmpty) {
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
          itemCount: reels.length,
          onPageChanged: _onPageChanged,
          itemBuilder: (context, index) {
            final reel = reels[index];
            return Stack(
              children: [
                VideoFeedWidget(
                  reel: reel,
                  isVisible: _currentIndex == index && isReelsTabActive,
                ),
                ReelInfoOverlay(
                  reel: reel,
                  onFollow: () {},
                ),
              ],
            );
          },
        );
      },
      loading: () => Center(child: CircularProgressIndicator(color: theme.colorScheme.primary)),
      error: (err, stack) => Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            EnvironmentConfig.isProduction ? l10n.somethingWentWrong : '${l10n.somethingWentWrong}: $err',
            textAlign: TextAlign.center,
            style: TextStyle(color: theme.colorScheme.error),
          ),
        ),
      ),
    );
  }
}
