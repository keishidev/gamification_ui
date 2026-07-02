import 'package:flutter/material.dart';

/// One entry in a points/coins history.
///
/// A positive [amount] is a credit (earned points), a negative amount is a
/// debit (spent points).
@immutable
class PointsTransaction {
  /// Creates a points history entry.
  const PointsTransaction({
    required this.label,
    required this.amount,
    required this.timestamp,
    this.icon,
  });

  /// What the transaction was for, e.g. "Weekly quest complete".
  final String label;

  /// Signed amount. Positive = earned, negative = spent.
  final int amount;

  /// When the transaction happened.
  final DateTime timestamp;

  /// Optional leading icon. Defaults to an up/down arrow based on [amount].
  final IconData? icon;

  /// Whether this transaction added points.
  bool get isCredit => amount >= 0;

  @override
  bool operator ==(Object other) {
    return other is PointsTransaction &&
        other.label == label &&
        other.amount == amount &&
        other.timestamp == timestamp &&
        other.icon == icon;
  }

  @override
  int get hashCode => Object.hash(label, amount, timestamp, icon);
}
