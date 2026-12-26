import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/router/active_tab_provider.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/reels/domain/entities/reel.dart';
import 'package:locato/features/reels/presentation/controllers/reels_controller.dart';
import 'package:locato/features/reels/presentation/widgets/video_feed_widget.dart';
import 'package:locato/features/reels/presentation/widgets/reel_info_overlay.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/config/environment_config.dart';
import 'package:locato/core/utils/seo_helper.dart';

// REFRESH
class ReelsPage extends ConsumerStatefulWidget {
  final String? initialReelId;
  const ReelsPage({super.key, this.initialReelId});

  @override
  ConsumerState<ReelsPage> createState() => _ReelsPageState();
}

class _ReelsPageState extends ConsumerState<ReelsPage> {
  late PageController _pageController;
  late TextEditingController _searchController;
  int _currentIndex = 0;
  String? _lastAutoScrolledReelId;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _searchController = TextEditingController(text: ref.read(shopSearchQueryProvider));
  }

  @override
  void didUpdateWidget(covariant ReelsPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialReelId != widget.initialReelId) {
      _lastAutoScrolledReelId = null;
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _searchController.dispose();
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
    SeoHelper.updateMetadata(
      title: 'Video Reels & Local Promotions',
      description: 'Watch short video reels and promotional clips from local businesses on Dhondoo To.',
      canonicalPath: widget.initialReelId != null ? '/reel/${widget.initialReelId}' : '/reels',
    );

    final reelsAsync = ref.watch(reelsControllerProvider);
    final activeTab = ref.watch(activeTabProvider);
    final isReelsTabActive = activeTab == 1;
    final l10n = context.l10n;
    final theme = Theme.of(context);
    
    // Auto-scroll when data arrives
    reelsAsync.whenData(_scrollToInitialReel);

    final isDesktop = !kIsWeb && (defaultTargetPlatform == TargetPlatform.windows || defaultTargetPlatform == TargetPlatform.linux || defaultTargetPlatform == TargetPlatform.macOS) || MediaQuery.of(context).size.width > 900;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Center(
        child: Container(
          width: isDesktop ? 450 : MediaQuery.of(context).size.width,
          height: isDesktop ? 800 : MediaQuery.of(context).size.height,
          decoration: isDesktop ? BoxDecoration(
            border: Border.all(color: theme.dividerColor, width: 0.5),
            borderRadius: BorderRadius.circular(16),
          ) : const BoxDecoration(),
          clipBehavior: isDesktop ? Clip.antiAlias : Clip.none,
          child: Stack(
            children: [
              reelsAsync.when(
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
                            onFollow: () {
                              // Handle follow logic here or via controller
                            },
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
              ),
              _buildTopBar(theme),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(ThemeData theme) {
    final l10n = context.l10n;
    final isDark = theme.brightness == Brightness.dark;

    return Positioned(
      top: MediaQuery.of(context).padding.top + 10,
      left: 16,
      right: 16,
      child: Row(
        children: [
          Text(
            l10n.reels,
            style: TextStyle(
              color: isDark ? Colors.white : theme.colorScheme.onSurface,
              fontSize: 24,
              fontWeight: FontWeight.bold,
              shadows: const [
                Shadow(
                  blurRadius: 4,
                  color: Colors.black45,
                  offset: Offset(0, 1),
                ),
              ],
            ),
          ),
          const Spacer(),
          IconButton(
            tooltip: l10n.addReel,
            icon: Icon(
              Icons.add_box_outlined,
              color: isDark ? Colors.white : theme.colorScheme.onSurface,
              size: 26,
            ),
            onPressed: () {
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
          PageGuideIconButton(
            youtubeUrl: EnvironmentConfig.youtubeReelsFeedGuide,
            iconSize: 28,
          ),
        ],
      ),
    );
  }
}
