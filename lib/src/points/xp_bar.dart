import 'package:flutter/material.dart';

import '../theme/gamification_theme.dart';
import '../util/format.dart';

/// A horizontal XP progress bar with an optional `current / max XP` label.
///
/// The fill animates whenever [current] changes.
class XpBar extends StatelessWidget {
  /// Creates an XP bar.
  const XpBar({
    super.key,
    required this.current,
    required this.max,
    this.height = 12,
    this.gradient,
    this.backgroundColor,
    this.showLabel = true,
    this.labelBuilder,
  });

  /// XP earned within the current level.
  final int current;

  /// XP required to complete the level.
  final int max;

  /// Bar thickness.
  final double height;

  /// Fill gradient. Defaults to a two-tone ramp of the theme's XP color.
  final Gradient? gradient;

  /// Track color. Defaults to the XP color at low opacity.
  final Color? backgroundColor;

  /// Whether to render the label under the bar.
  final bool showLabel;

  /// Builds the label. Defaults to `"1,250 / 2,000 XP"`. Replace for
  /// localization.
  final String Function(int current, int max)? labelBuilder;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gTheme = GamificationTheme.of(context);
    final fraction =
        max > 0 ? (current / max).clamp(0.0, 1.0).toDouble() : 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(height / 2),
          child: SizedBox(
            height: height,
            width: double.infinity,
            child: Stack(
              children: [
                Container(
                  color: backgroundColor ??
                      gTheme.xpColor.withValues(alpha: 0.15),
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
                          gradient: gradient ??
                              LinearGradient(
                                colors: [
                                  Color.lerp(
                                    gTheme.xpColor,
                                    Colors.white,
                                    0.3,
                                  )!,
                                  gTheme.xpColor,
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
        if (showLabel) ...[
          const SizedBox(height: 4),
          Text(
            labelBuilder?.call(current, max) ??
                '${formatGroupedDigits(current)} / ${formatGroupedDigits(max)} XP',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }
}
