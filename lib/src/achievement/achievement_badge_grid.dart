import 'package:flutter/material.dart';

import '../models/achievement.dart';
import '../theme/gamification_theme.dart';
import 'achievement_badge.dart';

/// A grid of [AchievementBadge]s with optional titles.
///
/// Non-scrollable by default so it can sit inside any scroll view; set
/// [shrinkWrap] to `false` to make the grid itself scrollable.
class AchievementBadgeGrid extends StatelessWidget {
  /// Creates a badge grid.
  const AchievementBadgeGrid({
    super.key,
    required this.achievements,
    this.crossAxisCount = 3,
    this.badgeSize = 64,
    this.showTitles = true,
    this.spacing = 16,
    this.onTap,
    this.shrinkWrap = true,
  });

  /// Achievements to display, in order.
  final List<Achievement> achievements;

  /// Badges per row.
  final int crossAxisCount;

  /// Diameter of each badge.
  final double badgeSize;

  /// Whether to show the achievement title under each badge.
  final bool showTitles;

  /// Gap between grid cells.
  final double spacing;

  /// Called when a badge is tapped.
  final ValueChanged<Achievement>? onTap;

  /// When `true` (default), the grid sizes itself and disables scrolling.
  final bool shrinkWrap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gTheme = GamificationTheme.of(context);
    return GridView.builder(
      shrinkWrap: shrinkWrap,
      physics: shrinkWrap ? const NeverScrollableScrollPhysics() : null,
      itemCount: achievements.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: spacing,
        mainAxisSpacing: spacing,
        mainAxisExtent: badgeSize + (showTitles ? 44 : 8),
      ),
      itemBuilder: (context, index) {
        final achievement = achievements[index];
        return InkWell(
          onTap: onTap == null ? null : () => onTap!(achievement),
          borderRadius: BorderRadius.circular(12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AchievementBadge.fromAchievement(
                achievement,
                size: badgeSize,
              ),
              if (showTitles) ...[
                const SizedBox(height: 6),
                Text(
                  achievement.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: achievement.unlocked
                        ? theme.colorScheme.onSurface
                        : gTheme.lockedColor,
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
