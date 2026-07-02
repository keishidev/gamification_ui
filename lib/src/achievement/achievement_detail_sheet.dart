import 'package:flutter/material.dart';

import '../models/achievement.dart';
import '../theme/gamification_theme.dart';
import '../util/format.dart';
import 'achievement_badge.dart';

/// Bottom-sheet content presenting one achievement in detail.
///
/// Usually shown via [showAchievementDetailSheet], but can be embedded in
/// any container (dialog, page section).
class AchievementDetailSheet extends StatelessWidget {
  /// Creates the detail content.
  const AchievementDetailSheet({
    super.key,
    required this.achievement,
    this.dateFormatter,
    this.unlockedLabel = 'Unlocked',
    this.progressLabel,
  });

  /// The achievement to display.
  final Achievement achievement;

  /// Formats [Achievement.unlockedAt]. Defaults to `2026/7/2 14:05`.
  final String Function(DateTime)? dateFormatter;

  /// Label for the earned state. Replace for localization.
  final String unlockedLabel;

  /// Builds the progress caption for locked achievements. Defaults to
  /// `current / target`.
  final String Function(int current, int target)? progressLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gTheme = GamificationTheme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: theme.colorScheme.outlineVariant,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 24),
          AchievementBadge.fromAchievement(
            achievement,
            size: 96,
            shine: achievement.unlocked,
          ),
          const SizedBox(height: 16),
          Text(
            achievement.title,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          if (achievement.description.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              achievement.description,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
          const SizedBox(height: 20),
          if (achievement.unlocked)
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: gTheme.positiveColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.check_circle,
                    size: 18,
                    color: gTheme.positiveColor,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    achievement.unlockedAt == null
                        ? unlockedLabel
                        : '$unlockedLabel · '
                            '${(dateFormatter ?? formatShortDateTime)(achievement.unlockedAt!)}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: gTheme.positiveColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            )
          else if (achievement.target > 0) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: SizedBox(
                height: 10,
                width: double.infinity,
                child: Stack(
                  children: [
                    Container(
                      color: (achievement.color ?? gTheme.xpColor)
                          .withValues(alpha: 0.15),
                    ),
                    FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: achievement.progress,
                      child: Container(
                        color: achievement.color ?? gTheme.xpColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              progressLabel?.call(achievement.current, achievement.target) ??
                  '${achievement.current} / ${achievement.target}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Opens a modal bottom sheet with an [AchievementDetailSheet].
Future<void> showAchievementDetailSheet(
  BuildContext context, {
  required Achievement achievement,
  String Function(DateTime)? dateFormatter,
  String unlockedLabel = 'Unlocked',
  String Function(int current, int target)? progressLabel,
}) {
  return showModalBottomSheet<void>(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) => SafeArea(
      child: AchievementDetailSheet(
        achievement: achievement,
        dateFormatter: dateFormatter,
        unlockedLabel: unlockedLabel,
        progressLabel: progressLabel,
      ),
    ),
  );
}
