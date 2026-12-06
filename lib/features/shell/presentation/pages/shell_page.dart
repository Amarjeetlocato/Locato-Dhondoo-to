import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/router/active_tab_provider.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/l10n/app_localizations.dart';

class ShellPage extends ConsumerStatefulWidget {
  final StatefulNavigationShell navigationShell;

  const ShellPage({
    super.key,
    required this.navigationShell,
  });

  @override
  ConsumerState<ShellPage> createState() => _ShellPageState();
}

class _ShellPageState extends ConsumerState<ShellPage> {
  // Track branch history to support "back" across tabs
  final List<int> _history = [0];

  DateTime? _lastExploreClick;

  @override
  void initState() {
    super.initState();
  }

  void _onDestinationSelected(int index) {
    // Check auth for protected tabs (Chat = index 2, Profile = index 3)
    if (index == 2 || index == 3) {
      if (!ModularLogic.checkAuthOrLogin(context, ref)) {
        return;
      }
    }

    // Detect double tap on Explore (index 0)
    if (index == 0 && widget.navigationShell.currentIndex == 0) {
      final now = DateTime.now();
      if (_lastExploreClick != null && now.difference(_lastExploreClick!) < const Duration(milliseconds: 500)) {
        _refreshExploreFeed();
      }
      _lastExploreClick = now;
    }

    // Update history
    setState(() {
      _history.remove(index);
      _history.add(index);
    });

    // Navigate to branch and ALWAYS reset to initial location (first page of that tab)
    widget.navigationShell.goBranch(
      index,
      initialLocation: true,
    );
  }

  Future<void> _refreshExploreFeed() async {
    final l10n = AppLocalizations.of(context)!;
    // Show a small snackbar to indicate refresh
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.refreshingFeed),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );

    await Future.wait([
      ref.read(shopControllerProvider.notifier).refresh(),
      ref.read(nearbyProductsControllerProvider.notifier).refresh(),
      ref.read(nearbyServicesControllerProvider.notifier).refresh(),
      ref.read(nearbyReelsControllerProvider.notifier).refresh(),
    ]).catchError((_) => []);
  }

  @override
  Widget build(BuildContext context) {
    final currentTab = widget.navigationShell.currentIndex;
    final isReels = currentTab == 1;
    final l10n = AppLocalizations.of(context)!;

    // Sync active tab with Riverpod so nested views (like Reels) pause videos on tab switch
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (ref.read(activeTabProvider) != currentTab) {
        ref.read(activeTabProvider.notifier).setTab(currentTab);
      }
    });
    
    return PopScope(
      canPop: _history.length <= 1,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;

        if (_history.length > 1) {
          setState(() {
            _history.removeLast();
            final prevIndex = _history.last;
            widget.navigationShell.goBranch(prevIndex);
          });
        }
      },
      child: Scaffold(
        body: widget.navigationShell,
        bottomNavigationBar: Theme(
          data: Theme.of(context).copyWith(
            navigationBarTheme: NavigationBarThemeData(
              labelTextStyle: WidgetStateProperty.resolveWith((states) {
                final color = isReels ? Colors.white : Colors.black;
                return TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w500);
              }),
            ),
          ),
          child: NavigationBar(
            backgroundColor: isReels ? Colors.black.withValues(alpha: 0.7) : Colors.white,
            indicatorColor: isReels ? Colors.white24 : null,
            selectedIndex: widget.navigationShell.currentIndex,
            onDestinationSelected: _onDestinationSelected,
            destinations: [
              NavigationDestination(
                icon: Icon(Icons.explore_outlined, color: isReels ? Colors.white70 : Colors.black87),
                selectedIcon: Icon(Icons.explore, color: isReels ? Colors.white : Colors.black),
                label: l10n.explore,
              ),
              NavigationDestination(
                icon: Icon(Icons.video_library_outlined, color: isReels ? Colors.white70 : Colors.black87),
                selectedIcon: Icon(Icons.video_library, color: isReels ? Colors.white : Colors.black),
                label: l10n.reels,
              ),
              NavigationDestination(
                icon: Icon(Icons.chat_outlined, color: isReels ? Colors.white70 : Colors.black87),
                selectedIcon: Icon(Icons.chat, color: isReels ? Colors.white : Colors.black),
                label: l10n.chat,
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline, color: isReels ? Colors.white70 : Colors.black87),
                selectedIcon: Icon(Icons.person, color: isReels ? Colors.white : Colors.black),
                label: l10n.profile,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
