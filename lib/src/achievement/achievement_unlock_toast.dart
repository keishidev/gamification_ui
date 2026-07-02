import 'dart:async';

import 'package:flutter/material.dart';

import '../celebration/shine.dart';
import '../models/achievement.dart';
import 'achievement_badge.dart';

/// The card shown by [showAchievementUnlockToast].
///
/// Can also be embedded directly (e.g. inside your own snackbar system).
class AchievementUnlockToast extends StatelessWidget {
  /// Creates an unlock toast card.
  const AchievementUnlockToast({
    super.key,
    required this.achievement,
    this.caption = 'Achievement unlocked!',
  });

  /// The achievement that was just earned.
  final Achievement achievement;

  /// Small heading above the achievement title. Replace for localization.
  final String caption;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = achievement.color ?? theme.colorScheme.primary;
    return Shine(
      child: Material(
        elevation: 6,
        borderRadius: BorderRadius.circular(16),
        color: theme.colorScheme.surface,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: accent.withValues(alpha: 0.5)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AchievementBadge.fromAchievement(achievement, size: 44),
              const SizedBox(width: 12),
              Flexible(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      caption,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: accent,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.4,
                      ),
                    ),
                    Text(
                      achievement.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Slides an [AchievementUnlockToast] in from the screen edge, waits
/// [duration], then slides it back out.
///
/// Uses the root [Overlay], so it works from anywhere below a
/// [MaterialApp]. The returned future completes when the toast is gone.
Future<void> showAchievementUnlockToast(
  BuildContext context, {
  required Achievement achievement,
  String caption = 'Achievement unlocked!',
  Duration duration = const Duration(seconds: 3),
  Alignment alignment = Alignment.topCenter,
}) {
  final overlay = Overlay.of(context, rootOverlay: true);
  final completer = Completer<void>();
  late final OverlayEntry entry;
  entry = OverlayEntry(
    builder: (context) => _AnimatedToastHost(
      alignment: alignment,
      duration: duration,
      onDismissed: () {
        entry.remove();
        completer.complete();
      },
      child: AchievementUnlockToast(
        achievement: achievement,
        caption: caption,
      ),
    ),
  );
  overlay.insert(entry);
  return completer.future;
}

class _AnimatedToastHost extends StatefulWidget {
  const _AnimatedToastHost({
    required this.child,
    required this.alignment,
    required this.duration,
    required this.onDismissed,
  });

  final Widget child;
  final Alignment alignment;
  final Duration duration;
  final VoidCallback onDismissed;

  @override
  State<_AnimatedToastHost> createState() => _AnimatedToastHostState();
}

class _AnimatedToastHostState extends State<_AnimatedToastHost>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 350),
  );
  Timer? _dismissTimer;

  bool get _fromTop => widget.alignment.y <= 0;

  @override
  void initState() {
    super.initState();
    _controller.forward();
    _dismissTimer = Timer(widget.duration, () async {
      await _controller.reverse();
      widget.onDismissed();
    });
  }

  @override
  void dispose() {
    _dismissTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final slide = Tween<Offset>(
      begin: Offset(0, _fromTop ? -1.5 : 1.5),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );
    return SafeArea(
      child: Align(
        alignment: widget.alignment,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SlideTransition(
            position: slide,
            child: FadeTransition(
              opacity: _controller,
              child: widget.child,
            ),
          ),
        ),
      ),
    );
  }
}
