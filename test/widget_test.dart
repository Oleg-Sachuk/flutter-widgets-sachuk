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

    testWidgets('edit profile checks name and saves', (tester) async {
      await tester.pumpWidget(const MobileWidgetsApp());
      await tester.tap(find.text('Профіль'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Редагувати'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField).first, '');
      await tester.tap(find.text('Зберегти'));
      await tester.pump();
      expect(find.text("Ім'я не може бути порожнім"), findsOneWidget);

      await tester.enterText(find.byType(TextField).first, 'Іван Петренко');
      await tester.tap(find.text('Зберегти'));
      await tester.pumpAndSettle();
      expect(find.text('Іван Петренко'), findsOneWidget);
      expect(find.byType(AlertDialog), findsNothing);
    });

    testWidgets('showcase button changes style and counts taps', (tester) async {
      await tester.pumpWidget(const MobileWidgetsApp());
      await tester.tap(find.text('Віджети'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('outline'));
      await tester.pumpAndSettle();
      expect(find.widgetWithText(OutlinedButton, 'Натиснуто 0'), findsOneWidget);

      await tester.tap(find.text('Натиснуто 0'));
      await tester.pumpAndSettle();
      expect(find.text('Натиснуто 1'), findsOneWidget);
    });
  });
}
