import 'package:flutter/material.dart';

import '../models/achievement.dart';
import '../theme/gamification_theme.dart';
import '../util/format.dart';
import 'achievement_badge.dart';

/// A card summarizing one achievement: badge, title, description, and either
/// a progress bar (locked) or an unlocked confirmation.
class AchievementProgressCard extends StatelessWidget {
  /// Creates an achievement summary card.
  const AchievementProgressCard({
    super.key,
    required this.achievement,
    this.onTap,
    this.dateFormatter,
    this.unlockedLabel = 'Unlocked',
  });

  /// The achievement to display.
  final Achievement achievement;

  /// Called when the card is tapped.
  final VoidCallback? onTap;

  /// Formats [Achievement.unlockedAt]. Defaults to `2026/7/2 14:05`.
  final String Function(DateTime)? dateFormatter;

  /// Label shown next to the checkmark once earned. Replace for
  /// localization.
  final String unlockedLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gTheme = GamificationTheme.of(context);
    final accent = achievement.color ?? theme.colorScheme.primary;

    return Material(
      color: theme.colorScheme.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: theme.colorScheme.outlineVariant),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AchievementBadge.fromAchievement(achievement, size: 48),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      achievement.title,
                      style: theme.textTheme.titleSmall
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    if (achievement.description.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        achievement.description,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                    const SizedBox(height: 10),
                    if (achievement.unlocked)
                      Row(
                        children: [
                          Icon(
                            Icons.check_circle,
                            size: 16,
                            color: gTheme.positiveColor,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            achievement.unlockedAt == null
                                ? unlockedLabel
                                : '$unlockedLabel · '
                                    '${(dateFormatter ?? formatShortDateTime)(achievement.unlockedAt!)}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: gTheme.positiveColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      )
                    else ...[
                      _AnimatedProgressBar(
                        progress: achievement.progress,
                        color: accent,
                      ),
                      if (achievement.target > 0) ...[
                        const SizedBox(height: 4),
                        Text(
                          '${achievement.current} / ${achievement.target}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AnimatedProgressBar extends StatelessWidget {
  const _AnimatedProgressBar({required this.progress, required this.color});

  final double progress;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: SizedBox(
        height: 8,
        width: double.infinity,
        child: Stack(
          children: [
            Container(color: color.withValues(alpha: 0.15)),
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: progress.clamp(0.0, 1.0)),
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeOutCubic,
              builder: (context, value, _) {
                return FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: value,
                  child: Container(color: color),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
