import 'package:flutter/widgets.dart';

/// Sweeps a diagonal light band across [child] on a loop.
///
/// A subtle "glare" effect for unlocked badges and celebration toasts. Set
/// [enabled] to `false` to render [child] untouched.
class Shine extends StatefulWidget {
  /// Creates a shine sweep over [child].
  const Shine({
    super.key,
    required this.child,
    this.enabled = true,
    this.duration = const Duration(milliseconds: 1100),
    this.interval = const Duration(milliseconds: 1600),
    this.color = const Color(0x59FFFFFF),
  });

  /// The widget to sweep light across.
  final Widget child;

  /// Whether the effect is running.
  final bool enabled;

  /// Time for one sweep across the child.
  final Duration duration;

  /// Pause between sweeps.
  final Duration interval;

  /// Color of the light band. Use low opacity for subtlety.
  final Color color;

  @override
  State<Shine> createState() => _ShineState();
}

class _ShineState extends State<Shine> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  Duration get _total => widget.duration + widget.interval;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: _total);
    if (widget.enabled) _controller.repeat();
  }

  @override
  void didUpdateWidget(Shine oldWidget) {
    super.didUpdateWidget(oldWidget);
    _controller.duration = _total;
    if (widget.enabled && !oldWidget.enabled) {
      _controller.repeat();
    } else if (!widget.enabled && oldWidget.enabled) {
      _controller.stop();
      _controller.value = 0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled) return widget.child;
    final sweepFraction =
        _total.inMilliseconds == 0 ? 1.0 : widget.duration.inMilliseconds / _total.inMilliseconds;
    return AnimatedBuilder(
      animation: _controller,
      child: widget.child,
      builder: (context, child) {
        // Map the full loop (sweep + pause) onto a 0–1 sweep position; the
        // band parks off-screen during the pause.
        final t = (_controller.value / sweepFraction).clamp(0.0, 1.0);
        final dx = -1.5 + 3.0 * t;
        return ShaderMask(
          blendMode: BlendMode.srcATop,
          shaderCallback: (bounds) {
            return LinearGradient(
              begin: Alignment(dx - 1.0, -0.4),
              end: Alignment(dx + 1.0, 0.4),
              colors: [
                widget.color.withValues(alpha: 0),
                widget.color,
                widget.color.withValues(alpha: 0),
              ],
              stops: const [0.35, 0.5, 0.65],
            ).createShader(bounds);
          },
          child: child,
        );
      },
    );
  }
}
