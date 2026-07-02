import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamification_ui/gamification_ui.dart';

void main() {
  group('Pulse', () {
    testWidgets('wraps its child and can be static', (tester) async {
      await tester.pumpWidget(const MaterialApp(
        home: Pulse(animate: false, child: Text('p')),
      ));
      expect(find.text('p'), findsOneWidget);
    });

    testWidgets('animates without settling forever', (tester) async {
      await tester.pumpWidget(const MaterialApp(
        home: Pulse(child: Text('p')),
      ));
      await tester.pump(const Duration(seconds: 2));
      expect(find.text('p'), findsOneWidget);
    });
  });

  group('Shine', () {
    testWidgets('disabled shine renders child directly', (tester) async {
      await tester.pumpWidget(const MaterialApp(
        home: Shine(enabled: false, child: Text('s')),
      ));
      expect(find.text('s'), findsOneWidget);
      expect(find.byType(ShaderMask), findsNothing);
    });

    testWidgets('enabled shine applies a shader mask', (tester) async {
      await tester.pumpWidget(const MaterialApp(
        home: Shine(child: Text('s')),
      ));
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.byType(ShaderMask), findsOneWidget);
    });
  });

  group('ConfettiOverlay', () {
    testWidgets('paints on burst and clears after the duration',
        (tester) async {
      final controller = ConfettiController();
      await tester.pumpWidget(MaterialApp(
        home: ConfettiOverlay(
          controller: controller,
          duration: const Duration(milliseconds: 500),
          child: const Scaffold(body: Text('page')),
        ),
      ));
      expect(
        find.descendant(
          of: find.byType(ConfettiOverlay),
          matching: find.byType(CustomPaint),
        ),
        findsNothing,
      );

      controller.burst();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(
        find.descendant(
          of: find.byType(ConfettiOverlay),
          matching: find.byType(CustomPaint),
        ),
        findsOneWidget,
      );

      await tester.pump(const Duration(milliseconds: 600));
      expect(
        find.descendant(
          of: find.byType(ConfettiOverlay),
          matching: find.byType(CustomPaint),
        ),
        findsNothing,
      );
      expect(controller.burstCount, 1);
    });
  });
}
