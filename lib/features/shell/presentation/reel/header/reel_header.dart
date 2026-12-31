import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/features/reels/presentation/controllers/reels_controller.dart';
import 'add_reel_widget.dart';
import 'guide_widget.dart';

class ReelHeader extends ConsumerWidget {
  const ReelHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final isDark = theme.brightness == Brightness.dark;
    final activeFilter = ref.watch(reelFeedFilterProvider);

    return Positioned(
      top: MediaQuery.of(context).padding.top + 10,
      left: 12,
      right: 12,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Text(
                l10n.reels,
                style: TextStyle(
                  color: isDark ? Colors.white : theme.colorScheme.onSurface,
                  fontSize: 22,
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
              const AddReelWidget(),
              const GuideWidget(),
            ],
          ),
          const SizedBox(height: 6),
          // Filter Chips Row
          Row(
            children: [
              _buildFilterChip(
                ref: ref,
                label: 'All Feed',
                filter: ReelFeedFilter.all,
                isSelected: activeFilter == ReelFeedFilter.all,
              ),
              const SizedBox(width: 6),
              _buildFilterChip(
                ref: ref,
                label: 'Videos',
                filter: ReelFeedFilter.reels,
                isSelected: activeFilter == ReelFeedFilter.reels,
              ),
              const SizedBox(width: 6),
              _buildFilterChip(
                ref: ref,
                label: 'Statuses',
                filter: ReelFeedFilter.status,
                isSelected: activeFilter == ReelFeedFilter.status,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip({
    required WidgetRef ref,
    required String label,
    required ReelFeedFilter filter,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () {
        ref.read(reelFeedFilterProvider.notifier).setFilter(filter);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.orange.shade800
              : Colors.black.withValues(alpha: 0.45),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? Colors.orange
                : Colors.white.withValues(alpha: 0.25),
            width: 1.0,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.orange.withValues(alpha: 0.3),
                    blurRadius: 6,
                  )
                ]
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 10.5,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
