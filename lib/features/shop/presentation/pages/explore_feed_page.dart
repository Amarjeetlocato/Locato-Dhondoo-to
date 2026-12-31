import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/shell/presentation/special/accessibility/accessibility_menu.dart';
import 'package:locato/core/utils/seo_helper.dart';
import 'package:locato/features/shell/presentation/explore/header/explore_header.dart';
import 'package:locato/features/shell/presentation/explore/body/explore_body.dart';

class ExploreFeedPage extends ConsumerStatefulWidget {
  const ExploreFeedPage({super.key});

  @override
  ConsumerState<ExploreFeedPage> createState() => _ExploreFeedPageState();
}

class _ExploreFeedPageState extends ConsumerState<ExploreFeedPage> {
  @override
  Widget build(BuildContext context) {
    SeoHelper.updateMetadata(
      title: 'Explore Nearby Local Shops & Services',
      description:
          'Discover nearby local businesses, products, bookable services, and promotional video reels on Dhondoo To.',
      canonicalPath: '/explore',
    );

    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      floatingActionButton: const AccessibilityActionMenu(),
      body: const SafeArea(
        child: Column(
          children: [
            ExploreHeader(),
            Expanded(
              child: ExploreBody(),
            ),
          ],
        ),
      ),
    );
  }
}
