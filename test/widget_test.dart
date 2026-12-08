import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:mobile_widgets_app/main.dart';

final heart = find.byWidgetPredicate(
  (w) => w is Icon && w.icon == Icons.favorite && w.size == null,
);

Future<void> openProducts(WidgetTester tester) async {
  await tester.pumpWidget(const MobileWidgetsApp());
  await tester.tap(find.text('Товари'));
  await tester.pump();
  await tester.pump(const Duration(seconds: 2));
  await tester.pumpAndSettle();
}

void main() {
  group('App flow', () {
    testWidgets('products load after shimmer', (tester) async {
      await openProducts(tester);

      expect(find.text('Навушники'), findsOneWidget);
    });

    testWidgets('add to cart updates badge', (tester) async {
      await openProducts(tester);

      await tester.tap(find.byIcon(Icons.add_shopping_cart).first);
      await tester.pump();

      expect(find.text('Навушники додано в кошик'), findsOneWidget);
      expect(find.text('1'), findsOneWidget);

      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();
    });

    testWidgets('favorite button and swipe toggle favorite', (tester) async {
      await openProducts(tester);

      expect(heart, findsNothing);

      await tester.tap(find.byIcon(Icons.favorite_border).first);
      await tester.pumpAndSettle();
      expect(heart, findsOneWidget);

      await tester.drag(find.byType(Dismissible).first, const Offset(500, 0));
      await tester.pumpAndSettle();
      expect(heart, findsNothing);
    });

    testWidgets('profile shows user', (tester) async {
      await tester.pumpWidget(const MobileWidgetsApp());
      await tester.tap(find.text('Профіль'));
      await tester.pumpAndSettle();

      expect(find.text('oleh.sachuk@example.com'), findsOneWidget);
    });
  });
}
