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
  group('formatGroupedDigits', () {
    test('groups thousands', () {
      expect(formatGroupedDigits(0), '0');
      expect(formatGroupedDigits(999), '999');
      expect(formatGroupedDigits(1000), '1,000');
      expect(formatGroupedDigits(1234567), '1,234,567');
      expect(formatGroupedDigits(-42000), '-42,000');
    });
  });

  group('AnimatedPointsCounter', () {
    testWidgets('renders initial value without animating', (tester) async {
      await tester.pumpWidget(_wrap(const AnimatedPointsCounter(value: 1500)));
      expect(find.text('1,500'), findsOneWidget);
    });

    testWidgets('rolls to a new value', (tester) async {
      await tester.pumpWidget(_wrap(const AnimatedPointsCounter(value: 100)));
      await tester.pumpWidget(_wrap(const AnimatedPointsCounter(value: 200)));
      await tester.pump(const Duration(milliseconds: 300));
      final Text text = tester.widget(find.byType(Text));
      final shown = int.parse(text.data!.replaceAll(',', ''));
      expect(shown, greaterThan(100));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('200'), findsOneWidget);
    });
  });

  group('PointsBalanceChip', () {
    testWidgets('shows balance and handles taps', (tester) async {
      var taps = 0;
      await tester.pumpWidget(_wrap(PointsBalanceChip(
        points: 2450,
        onTap: () => taps++,
      )));
      expect(find.text('2,450'), findsOneWidget);
      await tester.tap(find.byType(PointsBalanceChip));
      expect(taps, 1);
    });
  });

  group('XpBar', () {
    testWidgets('shows default label', (tester) async {
      await tester.pumpWidget(_wrap(const XpBar(current: 1250, max: 2000)));
      await tester.pump(const Duration(milliseconds: 700));
      expect(find.text('1,250 / 2,000 XP'), findsOneWidget);
    });
  });

  group('LevelCard', () {
    testWidgets('shows level and XP', (tester) async {
      await tester.pumpWidget(_wrap(const LevelCard(
        level: 12,
        currentXp: 340,
        requiredXp: 500,
      )));
      await tester.pump(const Duration(milliseconds: 700));
      expect(find.text('12'), findsOneWidget);
      expect(find.text('Level 12'), findsOneWidget);
      expect(find.text('340 / 500 XP'), findsOneWidget);
    });
  });

  group('PointsHistoryList', () {
    testWidgets('renders credits and debits with signs', (tester) async {
      final transactions = [
        PointsTransaction(
          label: 'Quest complete',
          amount: 120,
          timestamp: DateTime(2026, 7, 1, 9, 30),
        ),
        PointsTransaction(
          label: 'Theme unlock',
          amount: -50,
          timestamp: DateTime(2026, 7, 2, 18, 5),
        ),
      ];
      await tester.pumpWidget(_wrap(PointsHistoryList(
        transactions: transactions,
      )));
      expect(find.text('Quest complete'), findsOneWidget);
      expect(find.text('+120'), findsOneWidget);
      expect(find.text('-50'), findsOneWidget);
      expect(find.textContaining('2026/7/1'), findsOneWidget);
    });
  });

  group('TierBadge', () {
    testWidgets('shows tier label and diamond icon for diamond',
        (tester) async {
      await tester.pumpWidget(_wrap(const TierBadge(tier: Tier.diamond)));
      expect(find.text('Diamond'), findsOneWidget);
      expect(find.byIcon(Icons.diamond), findsOneWidget);
    });

    testWidgets('custom label overrides default', (tester) async {
      await tester.pumpWidget(_wrap(const TierBadge(
        tier: Tier.gold,
        label: 'ゴールド',
      )));
      expect(find.text('ゴールド'), findsOneWidget);
    });
  });
}
