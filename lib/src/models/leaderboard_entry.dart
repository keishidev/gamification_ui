import 'package:flutter/material.dart';

/// One row of a leaderboard.
@immutable
class LeaderboardEntry {
  /// Creates a leaderboard row.
  const LeaderboardEntry({
    required this.rank,
    required this.name,
    required this.score,
    this.avatar,
    this.isCurrentUser = false,
    this.rankDelta,
  });

  /// 1-based position in the ranking.
  final int rank;

  /// Display name.
  final String name;

  /// Score shown at the trailing edge.
  final int score;

  /// Optional avatar widget. Defaults to a circle with the name's initial.
  final Widget? avatar;

  /// Highlights this row as the viewing user.
  final bool isCurrentUser;

  /// Rank change since the previous period. Positive = climbed, negative =
  /// dropped, `0` = unchanged, `null` = don't show an indicator.
  final int? rankDelta;
}
