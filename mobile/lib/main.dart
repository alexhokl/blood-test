import 'package:flutter_helper/theme.dart';
import 'package:flutter_helper/ui.dart';
import 'package:material_ui/material_ui.dart';

import 'pages/report_list_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Loaded before the first frame, so the app never flashes the wrong theme.
  runApp(BloodTestApp(initialThemeMode: await loadThemeMode()));
}

/// BloodTestApp records blood test results and shows how each test changes
/// over time. It shows what the lab printed and compares a value only with
/// the reference range printed next to it.
class BloodTestApp extends StatelessWidget {
  const BloodTestApp({super.key, this.initialThemeMode = ThemeMode.system});

  /// The theme mode to start with, as stored by the settings page.
  final ThemeMode initialThemeMode;

  static final _themes = themesFromSeed(appSeedColor);

  @override
  Widget build(BuildContext context) {
    return ThemeModeScope(
      initialMode: initialThemeMode,
      builder: (context, mode) => MaterialApp(
        title: 'Blood tests',
        theme: _themes.light,
        darkTheme: _themes.dark,
        themeMode: mode,
        home: const ReportListPage(),
      ),
    );
  }
}
