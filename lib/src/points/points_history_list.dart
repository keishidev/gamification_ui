import 'package:flutter/material.dart';

import '../models/points_transaction.dart';
import '../theme/gamification_theme.dart';
import '../util/format.dart';

/// A list of [PointsTransaction]s, credits green and debits red.
///
/// Non-scrollable by default so it embeds in any scroll view; set
/// [shrinkWrap] to `false` to scroll independently.
class PointsHistoryList extends StatelessWidget {
  /// Creates a points history list.
  const PointsHistoryList({
    super.key,
    required this.transactions,
    this.shrinkWrap = true,
    this.dateFormatter,
    this.amountFormatter,
  });

  /// Transactions in display order (typically newest first).
  final List<PointsTransaction> transactions;

  /// When `true` (default), sizes itself and disables scrolling.
  final bool shrinkWrap;

  /// Formats timestamps. Defaults to `2026/7/2 14:05`.
  final String Function(DateTime)? dateFormatter;

  /// Formats amounts (without sign handling). Defaults to thousands
  /// separators.
  final String Function(int)? amountFormatter;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: shrinkWrap,
      physics: shrinkWrap ? const NeverScrollableScrollPhysics() : null,
      itemCount: transactions.length,
      separatorBuilder: (_, _) => const Divider(height: 1),
      itemBuilder: (context, index) => PointsHistoryTile(
        transaction: transactions[index],
        dateFormatter: dateFormatter,
        amountFormatter: amountFormatter,
      ),
    );
  }
}

/// A single row of a [PointsHistoryList].
class PointsHistoryTile extends StatelessWidget {
  /// Creates a history row.
  const PointsHistoryTile({
    super.key,
    required this.transaction,
    this.dateFormatter,
    this.amountFormatter,
  });

  /// The transaction to display.
  final PointsTransaction transaction;

  /// Formats the timestamp. Defaults to `2026/7/2 14:05`.
  final String Function(DateTime)? dateFormatter;

  /// Formats the absolute amount. Defaults to thousands separators.
  final String Function(int)? amountFormatter;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gTheme = GamificationTheme.of(context);
    final credit = transaction.isCredit;
    final color = credit ? gTheme.positiveColor : gTheme.negativeColor;
    final formatAmount = amountFormatter ?? formatGroupedDigits;

    return ListTile(
      leading: CircleAvatar(
        backgroundColor: color.withValues(alpha: 0.12),
        child: Icon(
          transaction.icon ??
              (credit ? Icons.arrow_upward : Icons.arrow_downward),
          size: 20,
          color: color,
        ),
      ),
      title: Text(
        transaction.label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        (dateFormatter ?? formatShortDateTime)(transaction.timestamp),
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
      trailing: Text(
        '${credit ? '+' : '-'}${formatAmount(transaction.amount.abs())}',
        style: theme.textTheme.titleSmall?.copyWith(
          color: color,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
