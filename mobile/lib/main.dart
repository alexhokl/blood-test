import 'package:flutter_helper/ui.dart';
import 'package:material_ui/material_ui.dart';

import 'pages/report_list_page.dart';

void main() {
  runApp(const BloodTestApp());
}

/// BloodTestApp records blood test results and shows how each test changes
/// over time. It shows what the lab printed and compares a value only with
/// the reference range printed next to it.
class BloodTestApp extends StatelessWidget {
  const BloodTestApp({super.key});

  static final _themes = themesFromSeed(Colors.blue);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Blood tests',
      theme: _themes.light,
      darkTheme: _themes.dark,
      home: const ReportListPage(),
    );
  }
}
