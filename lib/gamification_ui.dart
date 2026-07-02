/// Headless gamification UI components for Flutter: achievements, streaks,
/// points, and leaderboards.
///
/// Widgets only — no storage, no network calls, no game logic. Pass plain
/// Dart values in, get polished gamification UI out.
library;

// Models
export 'src/models/achievement.dart';
export 'src/models/leaderboard_entry.dart';
export 'src/models/points_transaction.dart';
export 'src/models/tier.dart';

// Theme
export 'src/theme/gamification_theme.dart';

// Celebration primitives
export 'src/celebration/confetti.dart';
export 'src/celebration/pulse.dart';
export 'src/celebration/shine.dart';

// Achievement
export 'src/achievement/achievement_badge.dart';
export 'src/achievement/achievement_badge_grid.dart';
export 'src/achievement/achievement_detail_sheet.dart';
export 'src/achievement/achievement_progress_card.dart';
export 'src/achievement/achievement_unlock_toast.dart';

// Streak
export 'src/streak/streak_flame_counter.dart';
export 'src/streak/streak_milestone_bar.dart';
export 'src/streak/streak_weekly_calendar.dart';

// Points
export 'src/points/animated_points_counter.dart';
export 'src/points/level_card.dart';
export 'src/points/points_balance_chip.dart';
export 'src/points/points_history_list.dart';
export 'src/points/tier_badge.dart';
export 'src/points/xp_bar.dart';

// Leaderboard
export 'src/leaderboard/leaderboard_list.dart';
export 'src/leaderboard/leaderboard_podium.dart';
export 'src/leaderboard/rank_change_indicator.dart';

// Utilities
export 'src/util/format.dart';
