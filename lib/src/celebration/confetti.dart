import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// Triggers confetti bursts on a [ConfettiOverlay].
///
/// ```dart
/// final confetti = ConfettiController();
/// // ...
/// ConfettiOverlay(controller: confetti, child: Scaffold(...));
/// // ...
/// confetti.burst(); // 🎉
/// ```
class ConfettiController extends ChangeNotifier {
  int _burstCount = 0;

  /// Number of bursts fired so far.
  int get burstCount => _burstCount;

  /// Fires one confetti burst on every listening [ConfettiOverlay].
  void burst() {
    _burstCount++;
    notifyListeners();
  }
}

/// Paints confetti bursts over [child] when [controller] fires.
///
/// Purely visual: input events pass through to [child] untouched. Typically
/// wrapped around a `Scaffold` so confetti can rain over the whole screen.
class ConfettiOverlay extends StatefulWidget {
  /// Creates a confetti layer over [child].
  const ConfettiOverlay({
    super.key,
    required this.controller,
    required this.child,
    this.particleCount = 90,
    this.colors = const [
      Color(0xFFF44336),
      Color(0xFFFFB300),
      Color(0xFF4CAF50),
      Color(0xFF2196F3),
      Color(0xFF9C27B0),
      Color(0xFFFF6D00),
    ],
    this.duration = const Duration(milliseconds: 1400),
    this.origin = const Alignment(0, -0.3),
  });

  /// Fires bursts. One controller can drive multiple overlays.
  final ConfettiController controller;

  /// The subtree confetti is painted over.
  final Widget child;

  /// Particles per burst.
  final int particleCount;

  /// Palette to pick particle colors from.
  final List<Color> colors;

  /// How long a burst takes to fall and fade.
  final Duration duration;

  /// Where particles erupt from, in the overlay's coordinate space.
  final Alignment origin;

  @override
  State<ConfettiOverlay> createState() => _ConfettiOverlayState();
}

class _ConfettiOverlayState extends State<ConfettiOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animation = AnimationController(
    vsync: this,
    duration: widget.duration,
  );
  final math.Random _random = math.Random();
  List<_Particle> _particles = const [];

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onBurst);
  }

  @override
  void didUpdateWidget(ConfettiOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    _animation.duration = widget.duration;
    if (!identical(oldWidget.controller, widget.controller)) {
      oldWidget.controller.removeListener(_onBurst);
      widget.controller.addListener(_onBurst);
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onBurst);
    _animation.dispose();
    super.dispose();
  }

  void _onBurst() {
    setState(() {
      _particles = List.generate(
        widget.particleCount,
        (_) => _Particle.random(_random, widget.colors),
      );
    });
    _animation.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        Positioned.fill(
          child: IgnorePointer(
            child: AnimatedBuilder(
              animation: _animation,
              builder: (context, _) {
                if (!_animation.isAnimating && _animation.value == 0) {
                  return const SizedBox.shrink();
                }
                if (_animation.isCompleted) return const SizedBox.shrink();
                return CustomPaint(
                  painter: _ConfettiPainter(
                    particles: _particles,
                    progress: _animation.value,
                    origin: widget.origin,
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _Particle {
  const _Particle({
    required this.angle,
    required this.speed,
    required this.color,
    required this.size,
    required this.spin,
    required this.isCircle,
    required this.drift,
  });

  factory _Particle.random(math.Random random, List<Color> colors) {
    // Bias launch direction upward within a wide cone.
    final angle = -math.pi / 2 + (random.nextDouble() - 0.5) * math.pi * 1.1;
    return _Particle(
      angle: angle,
      speed: 0.35 + random.nextDouble() * 0.75,
      color: colors[random.nextInt(colors.length)],
      size: 4 + random.nextDouble() * 5,
      spin: (random.nextDouble() - 0.5) * 12,
      isCircle: random.nextBool(),
      drift: (random.nextDouble() - 0.5) * 0.25,
    );
  }

  /// Launch direction in radians.
  final double angle;

  /// Initial velocity as a fraction of the shorter canvas edge per second.
  final double speed;

  /// Fill color.
  final Color color;

  /// Longest edge in logical pixels.
  final double size;

  /// Rotation speed in radians per second.
  final double spin;

  /// Circle or rectangle shape.
  final bool isCircle;

  /// Horizontal sway applied over the fall.
  final double drift;
}

class _ConfettiPainter extends CustomPainter {
  _ConfettiPainter({
    required this.particles,
    required this.progress,
    required this.origin,
  });

  final List<_Particle> particles;
  final double progress;
  final Alignment origin;

  static const double _gravity = 1.1;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.shortestSide;
    final start = Offset(
      size.width * (origin.x + 1) / 2,
      size.height * (origin.y + 1) / 2,
    );
    final paint = Paint();
    final opacity = progress < 0.7 ? 1.0 : (1 - (progress - 0.7) / 0.3);

    for (final p in particles) {
      final t = progress;
      final dx = math.cos(p.angle) * p.speed * t * scale +
          p.drift * scale * math.sin(t * math.pi * 2);
      final dy = math.sin(p.angle) * p.speed * t * scale +
          _gravity * t * t * scale * 0.5;
      final position = start + Offset(dx, dy);

      paint.color = p.color.withValues(alpha: opacity);
      canvas.save();
      canvas.translate(position.dx, position.dy);
      canvas.rotate(p.spin * t);
      if (p.isCircle) {
        canvas.drawCircle(Offset.zero, p.size / 2, paint);
      } else {
        canvas.drawRect(
          Rect.fromCenter(
            center: Offset.zero,
            width: p.size,
            height: p.size * 0.6,
          ),
          paint,
        );
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_ConfettiPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        !identical(oldDelegate.particles, particles);
  }
}
