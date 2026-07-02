import 'package:flutter/material.dart';

import '../theme/gamification_theme.dart';

/// Progress from the last reached streak milestone toward the next one.
///
/// For `current: 12` with `milestones: [7, 30, 100]`, the bar fills from 7
/// to 30 and the caption reads "18 days to 30".
class StreakMilestoneBar extends StatelessWidget {
  /// Creates a milestone progress bar.
  ///
  /// [milestones] must be sorted ascending and non-empty.
  const StreakMilestoneBar({
    super.key,
    required this.current,
    this.milestones = const [7, 30, 100, 365],
    this.barHeight = 10,
    this.captionBuilder,
    this.completedCaption = 'All milestones reached!',
  });

  /// Current streak length.
  final int current;

  /// Milestone thresholds, ascending.
  final List<int> milestones;

  /// Height of the bar.
  final double barHeight;

  /// Builds the caption under the bar, given days remaining and the next
  /// milestone. Defaults to `"18 days to 30"`. Replace for localization.
  final String Function(int remaining, int next)? captionBuilder;

  /// Caption when every milestone is reached. Replace for localization.
  final String completedCaption;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gTheme = GamificationTheme.of(context);

    final done = current >= milestones.last;
    var prev = 0;
    var next = milestones.last;
    if (!done) {
      for (final m in milestones) {
        if (current < m) {
          next = m;
          break;
        }
        prev = m;
      }
    }
    final fraction = done
        ? 1.0
        : ((current - prev) / (next - prev)).clamp(0.0, 1.0).toDouble();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '$prev',
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.local_fire_department,
                  size: 16,
                  color: gTheme.flameColor,
                ),
                const SizedBox(width: 2),
                Text(
                  '$current',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: gTheme.flameColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Text(
              '$next',
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(barHeight / 2),
          child: SizedBox(
            height: barHeight,
            width: double.infinity,
            child: Stack(
              children: [
                Container(
                  color: gTheme.flameColor.withValues(alpha: 0.15),
                ),
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: fraction),
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeOutCubic,
                  builder: (context, value, _) {
                    return FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: value,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Color.lerp(
                                gTheme.flameColor,
                                Colors.yellow,
                                0.35,
                              )!,
                              gTheme.flameColor,
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          done
              ? completedCaption
              : captionBuilder?.call(next - current, next) ??
                  '${next - current} days to $next',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
