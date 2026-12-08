import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:mobile_widgets_app/widgets/animated_counter.dart';

Widget wrap(Widget child) {
  return MaterialApp(home: Scaffold(body: Center(child: child)));
}

void main() {
  group('AnimatedCounter Tests', () {
    testWidgets('starts from initial value', (tester) async {
      await tester.pumpWidget(wrap(const AnimatedCounter(initialValue: 3)));

      expect(find.text('3'), findsOneWidget);
    });

    testWidgets('plus and minus change value', (tester) async {
      await tester.pumpWidget(wrap(const AnimatedCounter()));

      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();
      expect(find.text('1'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.remove));
      await tester.pumpAndSettle();
      expect(find.text('0'), findsOneWidget);
    });

    testWidgets('does not go above max', (tester) async {
      await tester.pumpWidget(wrap(const AnimatedCounter(maxValue: 2)));

      for (var i = 0; i < 4; i++) {
        await tester.tap(find.byIcon(Icons.add));
        await tester.pumpAndSettle();
      }

      expect(find.text('2'), findsOneWidget);
      expect(find.text('Максимум!'), findsOneWidget);
    });

    testWidgets('calls onChanged', (tester) async {
      var last = -1;
      await tester.pumpWidget(
        wrap(AnimatedCounter(onChanged: (value) => last = value)),
      );

      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();
      expect(last, 1);
    });
  });
}
