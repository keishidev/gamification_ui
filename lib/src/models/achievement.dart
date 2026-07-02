import 'package:flutter/material.dart';

/// A plain data class describing one achievement.
///
/// This is the only input the achievement widgets need — where the data comes
/// from (REST API, local database, in-memory) is entirely up to you.
@immutable
class Achievement {
  /// Creates an achievement description.
  const Achievement({
    required this.id,
    required this.title,
    this.description = '',
    this.icon = Icons.emoji_events,
    this.color,
    this.unlocked = false,
    this.current = 0,
    this.target = 0,
    this.unlockedAt,
  });

  /// Stable identifier, useful for callbacks and list keys.
  final String id;

  /// Short display name, e.g. "First steps".
  final String title;

  /// Longer explanation shown in cards and detail sheets.
  final String description;

  /// Icon rendered inside the badge.
  final IconData icon;

  /// Accent color of the badge. Falls back to the theme's primary color.
  final Color? color;

  /// Whether the achievement has been earned.
  final bool unlocked;

  /// Current progress toward [target] (e.g. 3 posts out of 5).
  final int current;

  /// Progress required to unlock. `0` means the achievement is all-or-nothing.
  final int target;

  /// When the achievement was earned, if [unlocked].
  final DateTime? unlockedAt;

  /// Progress as a fraction in `0.0 – 1.0`.
  ///
  /// Returns `1.0` when [unlocked], and `0.0` for all-or-nothing achievements
  /// that are still locked.
  double get progress {
    if (unlocked) return 1;
    if (target <= 0) return 0;
    return (current / target).clamp(0.0, 1.0);
  }

  /// Returns a copy with the given fields replaced.
  Achievement copyWith({
    String? id,
    String? title,
    String? description,
    IconData? icon,
    Color? color,
    bool? unlocked,
    int? current,
    int? target,
    DateTime? unlockedAt,
  }) {
    return Achievement(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      unlocked: unlocked ?? this.unlocked,
      current: current ?? this.current,
      target: target ?? this.target,
      unlockedAt: unlockedAt ?? this.unlockedAt,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is Achievement &&
        other.id == id &&
        other.title == title &&
        other.description == description &&
        other.icon == icon &&
        other.color == color &&
        other.unlocked == unlocked &&
        other.current == current &&
        other.target == target &&
        other.unlockedAt == unlockedAt;
  }

  @override
  int get hashCode => Object.hash(
        id,
        title,
        description,
        icon,
        color,
        unlocked,
        current,
        target,
        unlockedAt,
      );
}
