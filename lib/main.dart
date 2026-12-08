import 'package:material_ui/material_ui.dart';

import 'screens/home_screen.dart';
import 'utils/app_scope.dart';
import 'utils/app_state.dart';
import 'utils/constants.dart';
import 'utils/themes.dart';

void main() {
  runApp(const MobileWidgetsApp());
}

class MobileWidgetsApp extends StatefulWidget {
  const MobileWidgetsApp({super.key});

  @override
  State<MobileWidgetsApp> createState() => _MobileWidgetsAppState();
}

class _MobileWidgetsAppState extends State<MobileWidgetsApp> {
  final AppState _state = AppState(user: defaultUser);

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScope(
      notifier: _state,
      child: MaterialApp(
        title: AppConstants.appTitle,
        debugShowCheckedModeBanner: false,
        theme: AppThemes.light,
        darkTheme: AppThemes.dark,
        home: const HomeScreen(),
      ),
    );
  }
}
