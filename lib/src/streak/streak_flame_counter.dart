import 'package:flutter/material.dart';

import '../celebration/pulse.dart';
import '../theme/gamification_theme.dart';

/// A flame icon with the current streak count, Duolingo-style.
///
/// The flame pulses while [active]; an inactive (broken) streak renders
/// greyed out and still.
class StreakFlameCounter extends StatelessWidget {
  /// Creates a streak counter.
  const StreakFlameCounter({
    super.key,
    required this.count,
    this.active = true,
    this.iconSize = 28,
    this.textStyle,
    this.animate = true,
  });

  /// Consecutive days (or whatever unit your streak counts).
  final int count;

  /// Whether the streak is alive. Broken streaks render grey.
  final bool active;

  /// Flame icon size; the number scales with it.
  final double iconSize;

  /// Overrides the number's text style.
  final TextStyle? textStyle;

  /// Set to `false` to disable the pulse (e.g. in dense lists).
  final bool animate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gTheme = GamificationTheme.of(context);
    final color = active ? gTheme.flameColor : gTheme.lockedColor;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Pulse(
          animate: animate && active,
          child: Icon(
            Icons.local_fire_department,
            color: color,
            size: iconSize,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          '$count',
          style: textStyle ??
              theme.textTheme.titleMedium?.copyWith(
                color: color,
                fontWeight: FontWeight.bold,
                fontSize: iconSize * 0.72,
              ),
        ),
      ],
    );
  }
}
