import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamification_ui/gamification_ui.dart';

Widget _wrap(Widget child) {
  return MaterialApp(
    home: Scaffold(
      body: Center(
        child: Padding(padding: const EdgeInsets.all(16), child: child),
      ),
    ),
  );
}

const _entries = [
  LeaderboardEntry(rank: 1, name: 'Aiko', score: 9800, rankDelta: 2),
  LeaderboardEntry(rank: 2, name: 'Ben', score: 9200, rankDelta: -1),
  LeaderboardEntry(
    rank: 3,
    name: 'Chika',
    score: 8700,
    isCurrentUser: true,
    rankDelta: 0,
  ),
];

void main() {
  group('LeaderboardList', () {
    testWidgets('renders every entry with formatted scores', (tester) async {
      await tester.pumpWidget(_wrap(const LeaderboardList(entries: _entries)));
      expect(find.text('Aiko'), findsOneWidget);
      expect(find.text('9,800'), findsOneWidget);
      expect(find.text('8,700'), findsOneWidget);
    });

    testWidgets('forwards taps with the entry', (tester) async {
      LeaderboardEntry? tapped;
      await tester.pumpWidget(_wrap(LeaderboardList(
        entries: _entries,
        onTap: (e) => tapped = e,
      )));
      await tester.tap(find.text('Ben'));
      expect(tapped?.rank, 2);
    });
  });

  group('LeaderboardPodium', () {
    testWidgets('renders top three by rank', (tester) async {
      await tester.pumpWidget(_wrap(const LeaderboardPodium(
        entries: _entries,
      )));
      expect(find.text('Aiko'), findsOneWidget);
      expect(find.text('Ben'), findsOneWidget);
      expect(find.text('Chika'), findsOneWidget);
      expect(find.text('1'), findsOneWidget);
      expect(find.text('2'), findsOneWidget);
      expect(find.text('3'), findsOneWidget);
    });

    testWidgets('tolerates missing ranks', (tester) async {
      await tester.pumpWidget(_wrap(const LeaderboardPodium(
        entries: [LeaderboardEntry(rank: 1, name: 'Solo', score: 100)],
      )));
      expect(find.text('Solo'), findsOneWidget);
      expect(find.text('1'), findsOneWidget);
      expect(find.text('2'), findsNothing);
    });
  });

  group('RankChangeIndicator', () {
    testWidgets('up, down, and neutral states', (tester) async {
      await tester.pumpWidget(_wrap(const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          RankChangeIndicator(delta: 3),
          RankChangeIndicator(delta: -2),
          RankChangeIndicator(delta: 0),
        ],
      )));
      expect(find.byIcon(Icons.arrow_drop_up), findsOneWidget);
      expect(find.byIcon(Icons.arrow_drop_down), findsOneWidget);
      expect(find.byIcon(Icons.remove), findsOneWidget);
      expect(find.text('3'), findsOneWidget);
      expect(find.text('2'), findsOneWidget);
    });
  });
}
