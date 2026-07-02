import 'package:flutter/material.dart';

import '../celebration/shine.dart';
import '../models/achievement.dart';
import '../theme/gamification_theme.dart';

/// A circular achievement badge.
///
/// Unlocked badges get a colored gradient; locked badges are greyed out with
/// a small lock, and can show a progress ring via [progress].
class AchievementBadge extends StatelessWidget {
  /// Creates a badge from raw values.
  const AchievementBadge({
    super.key,
    this.icon = Icons.emoji_events,
    this.unlocked = true,
    this.color,
    this.size = 64,
    this.progress,
    this.shine = false,
  });

  /// Creates a badge from an [Achievement].
  ///
  /// Locked achievements with a target show their progress ring
  /// automatically.
  AchievementBadge.fromAchievement(
    Achievement achievement, {
    super.key,
    this.size = 64,
    this.shine = false,
  })  : icon = achievement.icon,
        unlocked = achievement.unlocked,
        color = achievement.color,
        progress = !achievement.unlocked && achievement.target > 0
            ? achievement.progress
            : null;

  /// Icon in the center of the badge.
  final IconData icon;

  /// Whether the badge renders in its earned (colored) state.
  final bool unlocked;

  /// Accent color. Falls back to the theme's primary color.
  final Color? color;

  /// Diameter in logical pixels.
  final double size;

  /// Optional progress ring fraction (`0.0 – 1.0`) drawn around a locked
  /// badge. Ignored when [unlocked].
  final double? progress;

  /// Plays a light sweep across an unlocked badge.
  final bool shine;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gTheme = GamificationTheme.of(context);
    final accent = color ?? theme.colorScheme.primary;

    Widget badge;
    if (unlocked) {
      badge = Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.lerp(accent, Colors.white, 0.25)!,
              accent,
              Color.lerp(accent, Colors.black, 0.2)!,
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: accent.withValues(alpha: 0.4),
              blurRadius: size * 0.12,
              offset: Offset(0, size * 0.05),
            ),
          ],
        ),
        child: Icon(icon, color: Colors.white, size: size * 0.5),
      );
      if (shine) {
        badge = Shine(child: badge);
      }
    } else {
      badge = Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: theme.colorScheme.surfaceContainerHighest,
        ),
        child: Icon(icon, color: gTheme.lockedColor, size: size * 0.5),
      );
      badge = Stack(
        clipBehavior: Clip.none,
        children: [
          badge,
          if (progress != null)
            Positioned.fill(
              child: CircularProgressIndicator(
                value: progress!.clamp(0.0, 1.0),
                strokeWidth: size * 0.055,
                color: color ?? gTheme.xpColor,
                backgroundColor: Colors.transparent,
              ),
            ),
          Positioned(
            right: -size * 0.02,
            bottom: -size * 0.02,
            child: Container(
              padding: EdgeInsets.all(size * 0.07),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: theme.colorScheme.surface,
                border: Border.all(
                  color: theme.colorScheme.outlineVariant,
                ),
              ),
              child: Icon(
                Icons.lock,
                size: size * 0.18,
                color: gTheme.lockedColor,
              ),
            ),
          ),
        ],
      );
    }

    return SizedBox(width: size, height: size, child: badge);
  }
}
