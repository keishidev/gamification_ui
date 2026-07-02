import 'package:flutter/material.dart';

import '../util/format.dart';

/// A number that rolls smoothly to its new value whenever [value] changes.
///
/// The first build renders [value] instantly; only subsequent changes
/// animate.
class AnimatedPointsCounter extends StatelessWidget {
  /// Creates an animated counter.
  const AnimatedPointsCounter({
    super.key,
    required this.value,
    this.duration = const Duration(milliseconds: 600),
    this.curve = Curves.easeOutCubic,
    this.style,
    this.formatter,
  });

  /// The value to display.
  final int value;

  /// Roll duration when [value] changes.
  final Duration duration;

  /// Animation curve.
  final Curve curve;

  /// Text style. Defaults to the ambient [DefaultTextStyle].
  final TextStyle? style;

  /// Formats the displayed number. Defaults to thousands separators via
  /// [formatGroupedDigits].
  final String Function(int value)? formatter;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: value.toDouble(), end: value.toDouble()),
      duration: duration,
      curve: curve,
      builder: (context, animated, _) {
        final display = animated.round();
        return Text(
          formatter?.call(display) ?? formatGroupedDigits(display),
          style: style,
        );
      },
    );
  }
}
