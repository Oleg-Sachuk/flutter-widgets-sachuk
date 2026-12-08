import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:mobile_widgets_app/widgets/custom_button.dart';

Widget wrap(Widget child) {
  return MaterialApp(home: Scaffold(body: Center(child: child)));
}

void main() {
  group('CustomButton Widget Tests', () {
    testWidgets('should render text correctly', (tester) async {
      await tester.pumpWidget(wrap(const CustomButton(text: 'Купити')));

      expect(find.text('Купити'), findsOneWidget);
    });

    testWidgets('should call onPressed when tapped', (tester) async {
      var taps = 0;
      await tester.pumpWidget(
        wrap(CustomButton(text: 'Купити', onPressed: () => taps++)),
      );

      await tester.tap(find.text('Купити'));
      expect(taps, 1);
    });

    testWidgets('should show loading state', (tester) async {
      var taps = 0;
      await tester.pumpWidget(
        wrap(
          CustomButton(
            text: 'Купити',
            isLoading: true,
            onPressed: () => taps++,
          ),
        ),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.tap(find.text('Купити'), warnIfMissed: false);
      expect(taps, 0);
    });

    testWidgets('should use OutlinedButton for outline style', (tester) async {
      await tester.pumpWidget(
        wrap(
          const CustomButton(text: 'Скасувати', style: CustomButtonStyle.outline),
        ),
      );

      expect(find.byType(OutlinedButton), findsOneWidget);
    });

    testWidgets('should show icon', (tester) async {
      await tester.pumpWidget(
        wrap(const CustomButton(text: 'Видалити', icon: Icon(Icons.delete))),
      );

      expect(find.byIcon(Icons.delete), findsOneWidget);
    });
  });
}
