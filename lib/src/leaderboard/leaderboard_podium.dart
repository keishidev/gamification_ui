import 'package:flutter/material.dart';

import '../models/leaderboard_entry.dart';
import '../theme/gamification_theme.dart';
import '../util/format.dart';

/// A top-three podium: second place left, first place center (tallest),
/// third place right.
///
/// Entries are matched by [LeaderboardEntry.rank]; missing ranks leave an
/// empty slot.
class LeaderboardPodium extends StatelessWidget {
  /// Creates a podium.
  const LeaderboardPodium({
    super.key,
    required this.entries,
    this.height = 120,
    this.avatarRadius = 24,
    this.scoreFormatter,
  });

  /// Entries containing ranks 1–3 (extra entries are ignored).
  final List<LeaderboardEntry> entries;

  /// Height of the first-place block; others scale from it.
  final double height;

  /// Radius of the avatars above the blocks.
  final double avatarRadius;

  /// Formats scores. Defaults to thousands separators.
  final String Function(int)? scoreFormatter;

  LeaderboardEntry? _byRank(int rank) {
    for (final e in entries) {
      if (e.rank == rank) return e;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final gTheme = GamificationTheme.of(context);
    final format = scoreFormatter ?? formatGroupedDigits;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: _PodiumColumn(
            entry: _byRank(2),
            blockHeight: height * 0.72,
            color: gTheme.silver,
            avatarRadius: avatarRadius,
            scoreFormatter: format,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _PodiumColumn(
            entry: _byRank(1),
            blockHeight: height,
            color: gTheme.gold,
            avatarRadius: avatarRadius * 1.2,
            scoreFormatter: format,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _PodiumColumn(
            entry: _byRank(3),
            blockHeight: height * 0.55,
            color: gTheme.bronze,
            avatarRadius: avatarRadius,
            scoreFormatter: format,
          ),
        ),
      ],
    );
  }
}

class _PodiumColumn extends StatelessWidget {
  const _PodiumColumn({
    required this.entry,
    required this.blockHeight,
    required this.color,
    required this.avatarRadius,
    required this.scoreFormatter,
  });

  final LeaderboardEntry? entry;
  final double blockHeight;
  final Color color;
  final double avatarRadius;
  final String Function(int) scoreFormatter;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final e = entry;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (e != null) ...[
          e.avatar ??
              CircleAvatar(
                radius: avatarRadius,
                child: Text(
                  e.name.isEmpty
                      ? '?'
                      : e.name.characters.first.toUpperCase(),
                ),
              ),
          const SizedBox(height: 6),
          Text(
            e.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelMedium
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
          Text(
            scoreFormatter(e.score),
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 6),
        ],
        Container(
          height: blockHeight,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(12)),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color.lerp(color, Colors.white, 0.25)!,
                color,
              ],
            ),
          ),
          child: e == null
              ? null
              : Text(
                  '${e.rank}',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
        ),
      ],
    );
  }
}
