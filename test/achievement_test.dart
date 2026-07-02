import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamification_ui/gamification_ui.dart';

Widget _wrap(Widget child) {
  return MaterialApp(home: Scaffold(body: Center(child: child)));
}

void main() {
  const locked = Achievement(
    id: 'a1',
    title: 'Bookworm',
    description: 'Finish 5 lessons',
    current: 3,
    target: 5,
  );
  final unlocked = Achievement(
    id: 'a2',
    title: 'First steps',
    description: 'Complete your first lesson',
    unlocked: true,
    unlockedAt: DateTime(2026, 7, 2, 14, 5),
  );

  group('AchievementBadge', () {
    testWidgets('locked badge shows lock overlay', (tester) async {
      await tester.pumpWidget(
        _wrap(AchievementBadge.fromAchievement(locked)),
      );
      expect(find.byIcon(Icons.lock), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('unlocked badge has no lock', (tester) async {
      await tester.pumpWidget(
        _wrap(AchievementBadge.fromAchievement(unlocked)),
      );
      expect(find.byIcon(Icons.lock), findsNothing);
      expect(find.byIcon(Icons.emoji_events), findsOneWidget);
    });
  });

  group('AchievementBadgeGrid', () {
    testWidgets('renders all achievements and forwards taps', (tester) async {
      Achievement? tapped;
      await tester.pumpWidget(
        _wrap(
          AchievementBadgeGrid(
            achievements: [locked, unlocked],
            onTap: (a) => tapped = a,
          ),
        ),
      );
      expect(find.text('Bookworm'), findsOneWidget);
      expect(find.text('First steps'), findsOneWidget);
      await tester.tap(find.text('First steps'));
      expect(tapped, unlocked);
    });
  });

  group('AchievementProgressCard', () {
    testWidgets('locked card shows progress fraction', (tester) async {
      await tester.pumpWidget(_wrap(AchievementProgressCard(
        achievement: locked,
      )));
      await tester.pump(const Duration(milliseconds: 700));
      expect(find.text('3 / 5'), findsOneWidget);
    });

    testWidgets('unlocked card shows label and date', (tester) async {
      await tester.pumpWidget(_wrap(AchievementProgressCard(
        achievement: unlocked,
      )));
      expect(find.textContaining('Unlocked'), findsOneWidget);
      expect(find.textContaining('2026/7/2'), findsOneWidget);
    });
  });

  group('AchievementDetailSheet', () {
    testWidgets('show helper opens a bottom sheet', (tester) async {
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => showAchievementDetailSheet(
                context,
                achievement: locked,
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ));
      await tester.tap(find.text('open'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.byType(AchievementDetailSheet), findsOneWidget);
      expect(find.text('Bookworm'), findsOneWidget);
      expect(find.text('3 / 5'), findsOneWidget);
    });
  });

  group('showAchievementUnlockToast', () {
    testWidgets('slides in and auto-dismisses', (tester) async {
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => showAchievementUnlockToast(
                context,
                achievement: unlocked,
                duration: const Duration(seconds: 1),
              ),
              child: const Text('unlock'),
            ),
          ),
        ),
      ));
      await tester.tap(find.text('unlock'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.byType(AchievementUnlockToast), findsOneWidget);
      expect(find.text('Achievement unlocked!'), findsOneWidget);

      // Wait out the display duration plus the exit animation.
      await tester.pump(const Duration(seconds: 1));
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pump();
      expect(find.byType(AchievementUnlockToast), findsNothing);
    });
  });
}
