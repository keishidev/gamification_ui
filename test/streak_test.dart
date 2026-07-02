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

void main() {
  group('StreakFlameCounter', () {
    testWidgets('shows the count', (tester) async {
      await tester.pumpWidget(
        _wrap(const StreakFlameCounter(count: 12, animate: false)),
      );
      expect(find.text('12'), findsOneWidget);
      expect(find.byIcon(Icons.local_fire_department), findsOneWidget);
    });
  });

  group('StreakWeeklyCalendar', () {
    testWidgets('renders 7 day labels and flames for completed days',
        (tester) async {
      await tester.pumpWidget(_wrap(const StreakWeeklyCalendar(
        completed: [true, true, false, false, false, false, false],
        todayIndex: 2,
      )));
      expect(find.byIcon(Icons.local_fire_department), findsNWidgets(2));
      // Default labels M T W T F S S → 2×M-ish unique + duplicates by text.
      expect(find.text('M'), findsOneWidget);
      expect(find.text('W'), findsOneWidget);
      expect(find.text('F'), findsOneWidget);
      expect(find.text('T'), findsNWidgets(2));
      expect(find.text('S'), findsNWidgets(2));
    });
  });

  group('StreakMilestoneBar', () {
    testWidgets('computes segment between reached and next milestone',
        (tester) async {
      await tester.pumpWidget(_wrap(const StreakMilestoneBar(
        current: 12,
        milestones: [7, 30, 100],
      )));
      await tester.pump(const Duration(milliseconds: 700));
      expect(find.text('7'), findsOneWidget); // previous milestone
      expect(find.text('30'), findsOneWidget); // next milestone
      expect(find.text('12'), findsOneWidget); // current
      expect(find.text('18 days to 30'), findsOneWidget);
    });

    testWidgets('shows completed caption past the last milestone',
        (tester) async {
      await tester.pumpWidget(_wrap(const StreakMilestoneBar(
        current: 500,
        milestones: [7, 30, 100],
      )));
      await tester.pump(const Duration(milliseconds: 700));
      expect(find.text('All milestones reached!'), findsOneWidget);
    });
  });
}
