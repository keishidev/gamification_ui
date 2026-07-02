import 'package:flutter/material.dart';

import '../theme/gamification_theme.dart';

/// A compact ▲ / ▼ / – indicator for rank movement.
class RankChangeIndicator extends StatelessWidget {
  /// Creates a rank change indicator.
  const RankChangeIndicator({
    super.key,
    required this.delta,
    this.iconSize = 16,
    this.textStyle,
  });

  /// Positions climbed (positive) or dropped (negative). `0` renders a
  /// neutral dash.
  final int delta;

  /// Arrow size; the number scales with it.
  final double iconSize;

  /// Overrides the number's style.
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gTheme = GamificationTheme.of(context);

    final Color color;
    final IconData icon;
    if (delta > 0) {
      color = gTheme.positiveColor;
      icon = Icons.arrow_drop_up;
    } else if (delta < 0) {
      color = gTheme.negativeColor;
      icon = Icons.arrow_drop_down;
    } else {
      color = gTheme.lockedColor;
      icon = Icons.remove;
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: delta == 0 ? iconSize * 0.75 : iconSize, color: color),
        if (delta != 0)
          Text(
            '${delta.abs()}',
            style: textStyle ??
                theme.textTheme.labelSmall?.copyWith(
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
          ),
      ],
    );
  }
}
