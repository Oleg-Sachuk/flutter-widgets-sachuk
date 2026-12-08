import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:mobile_widgets_app/models/user.dart';
import 'package:mobile_widgets_app/widgets/profile_widget.dart';

const user = User(name: 'Олег Сачук', email: 'oleh@example.com', bio: 'AIK43');

Widget wrap(Widget child) {
  return MaterialApp(home: Scaffold(body: SingleChildScrollView(child: child)));
}

void main() {
  group('ProfileWidget Tests', () {
    testWidgets('shows name, email and initials', (tester) async {
      await tester.pumpWidget(wrap(const ProfileWidget(user: user)));

      expect(find.text('Олег Сачук'), findsOneWidget);
      expect(find.text('oleh@example.com'), findsOneWidget);
      expect(find.text('ОС'), findsOneWidget);
      expect(find.text('AIK43'), findsOneWidget);
    });

    testWidgets('compact mode hides bio', (tester) async {
      await tester.pumpWidget(
        wrap(const ProfileWidget(user: user, isCompact: true)),
      );

      expect(find.text('Олег Сачук'), findsOneWidget);
      expect(find.text('AIK43'), findsNothing);
    });

    testWidgets('calls onEditPressed', (tester) async {
      var pressed = false;
      await tester.pumpWidget(
        wrap(ProfileWidget(user: user, onEditPressed: () => pressed = true)),
      );

      await tester.tap(find.text('Редагувати'));
      expect(pressed, isTrue);
    });
  });
}
