import 'package:flutter/widgets.dart';

/// Gently scales [child] up and down in a loop.
///
/// Used to draw attention to live elements (an active streak flame, a "new"
/// badge). Set [animate] to `false` to freeze at rest size.
class Pulse extends StatefulWidget {
  /// Creates a pulsing wrapper around [child].
  const Pulse({
    super.key,
    required this.child,
    this.animate = true,
    this.minScale = 1.0,
    this.maxScale = 1.08,
    this.duration = const Duration(milliseconds: 900),
  });

  /// The widget to pulse.
  final Widget child;

  /// Whether the pulse loop is running.
  final bool animate;

  /// Scale at the rest end of the loop.
  final double minScale;

  /// Scale at the peak of the loop.
  final double maxScale;

  /// Time for one half-cycle (rest → peak).
  final Duration duration;

  @override
  State<Pulse> createState() => _PulseState();
}

class _PulseState extends State<Pulse> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.duration,
  );

  @override
  void initState() {
    super.initState();
    if (widget.animate) _controller.repeat(reverse: true);
  }

  @override
  void didUpdateWidget(Pulse oldWidget) {
    super.didUpdateWidget(oldWidget);
    _controller.duration = widget.duration;
    if (widget.animate && !oldWidget.animate) {
      _controller.repeat(reverse: true);
    } else if (!widget.animate && oldWidget.animate) {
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
    return ScaleTransition(
      scale: Tween<double>(begin: widget.minScale, end: widget.maxScale)
          .animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
      ),
      child: widget.child,
    );
  }
}
