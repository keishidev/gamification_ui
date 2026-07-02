import 'package:flutter/material.dart';

import '../models/leaderboard_entry.dart';
import '../theme/gamification_theme.dart';
import '../util/format.dart';
import 'rank_change_indicator.dart';

/// A ranking list with medal colors for the top three and a highlight for
/// the viewing user.
///
/// Non-scrollable by default so it embeds in any scroll view; set
/// [shrinkWrap] to `false` to scroll independently.
class LeaderboardList extends StatelessWidget {
  /// Creates a leaderboard list.
  const LeaderboardList({
    super.key,
    required this.entries,
    this.onTap,
    this.shrinkWrap = true,
    this.scoreFormatter,
  });

  /// Rows in display order.
  final List<LeaderboardEntry> entries;

  /// Called when a row is tapped.
  final ValueChanged<LeaderboardEntry>? onTap;

  /// When `true` (default), sizes itself and disables scrolling.
  final bool shrinkWrap;

  /// Formats scores. Defaults to thousands separators.
  final String Function(int)? scoreFormatter;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: shrinkWrap,
      physics: shrinkWrap ? const NeverScrollableScrollPhysics() : null,
      itemCount: entries.length,
      separatorBuilder: (_, _) => const Divider(height: 1),
      itemBuilder: (context, index) => _LeaderboardRow(
        entry: entries[index],
        onTap: onTap,
        scoreFormatter: scoreFormatter ?? formatGroupedDigits,
      ),
    );
  }
}

class _LeaderboardRow extends StatelessWidget {
  const _LeaderboardRow({
    required this.entry,
    required this.onTap,
    required this.scoreFormatter,
  });

  final LeaderboardEntry entry;
  final ValueChanged<LeaderboardEntry>? onTap;
  final String Function(int) scoreFormatter;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gTheme = GamificationTheme.of(context);
    final medal = gTheme.medalColor(entry.rank);

    return Material(
      color: entry.isCurrentUser
          ? theme.colorScheme.primary.withValues(alpha: 0.08)
          : Colors.transparent,
      child: InkWell(
        onTap: onTap == null ? null : () => onTap!(entry),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              Container(
                width: 28,
                height: 28,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: medal ?? Colors.transparent,
                ),
                child: Text(
                  '${entry.rank}',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: medal != null
                        ? Colors.white
                        : theme.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              entry.avatar ??
                  CircleAvatar(
                    radius: 18,
                    child: Text(
                      entry.name.isEmpty
                          ? '?'
                          : entry.name.characters.first.toUpperCase(),
                    ),
                  ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      entry.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: entry.isCurrentUser
                            ? FontWeight.bold
                            : FontWeight.w500,
                      ),
                    ),
                    if (entry.rankDelta != null)
                      RankChangeIndicator(delta: entry.rankDelta!),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                scoreFormatter(entry.score),
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
