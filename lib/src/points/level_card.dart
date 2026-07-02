import 'package:flutter/material.dart';

import '../theme/gamification_theme.dart';
import 'xp_bar.dart';

/// A card showing the user's level with an [XpBar] toward the next level.
class LevelCard extends StatelessWidget {
  /// Creates a level card.
  const LevelCard({
    super.key,
    required this.level,
    required this.currentXp,
    required this.requiredXp,
    this.title,
    this.subtitle,
  });

  /// Current level number, shown in the leading circle.
  final int level;

  /// XP earned within this level.
  final int currentXp;

  /// XP required to reach the next level.
  final int requiredXp;

  /// Heading text. Defaults to `"Level 12"`. Replace for localization.
  final String? title;

  /// Optional line under the title (e.g. a rank name).
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gTheme = GamificationTheme.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color.lerp(gTheme.xpColor, Colors.white, 0.25)!,
                  gTheme.xpColor,
                ],
              ),
            ),
            child: Text(
              '$level',
              style: theme.textTheme.titleLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title ?? 'Level $level',
                  style: theme.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w600),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
                const SizedBox(height: 8),
                XpBar(current: currentXp, max: requiredXp),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
