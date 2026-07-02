import 'package:flutter/material.dart';

import '../theme/gamification_theme.dart';

/// A row of seven day-circles showing which days of the week kept the
/// streak alive.
class StreakWeeklyCalendar extends StatelessWidget {
  /// Creates a weekly streak calendar.
  ///
  /// [completed] must contain exactly seven values, index 0 being the first
  /// day of [weekdayLabels].
  const StreakWeeklyCalendar({
    super.key,
    required this.completed,
    this.todayIndex = -1,
    this.weekdayLabels = const ['M', 'T', 'W', 'T', 'F', 'S', 'S'],
    this.daySize = 36,
  });

  /// Which of the seven days kept the streak.
  final List<bool> completed;

  /// Index (0–6) of today, highlighted with a ring. `-1` for no highlight.
  final int todayIndex;

  /// Single-character labels above the circles. Replace for localization or
  /// a different week start.
  final List<String> weekdayLabels;

  /// Diameter of each day circle.
  final double daySize;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gTheme = GamificationTheme.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (var i = 0; i < 7; i++)
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                weekdayLabels[i],
                style: theme.textTheme.labelSmall?.copyWith(
                  color: i == todayIndex
                      ? theme.colorScheme.primary
                      : theme.colorScheme.onSurfaceVariant,
                  fontWeight:
                      i == todayIndex ? FontWeight.bold : FontWeight.normal,
                ),
              ),
              const SizedBox(height: 6),
              Container(
                width: daySize,
                height: daySize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: completed[i]
                      ? gTheme.flameColor
                      : theme.colorScheme.surfaceContainerHighest,
                  border: i == todayIndex
                      ? Border.all(
                          color: theme.colorScheme.primary,
                          width: 2,
                        )
                      : null,
                ),
                child: completed[i]
                    ? Icon(
                        Icons.local_fire_department,
                        size: daySize * 0.55,
                        color: Colors.white,
                      )
                    : null,
              ),
            ],
          ),
      ],
    );
  }
}
