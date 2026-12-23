import 'package:flutter_helper/ui.dart';
import 'package:material_ui/material_ui.dart';

import '../services/blood_test_service.dart';
import 'trend_page.dart';

/// TestListPage lists the test catalogue by panel; a test opens its trend.
class TestListPage extends StatefulWidget {
  const TestListPage({super.key, required this.service});

  final BloodTestService service;

  @override
  State<TestListPage> createState() => _TestListPageState();
}

class _TestListPageState extends State<TestListPage> {
  late Future<List<Test>> _tests = widget.service.listTests();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Tests')),
      body: FutureBuilder<List<Test>>(
        future: _tests,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const LoadingView();
          }
          if (snapshot.hasError) {
            return ErrorState(
              error: snapshot.error!,
              onRetry: () =>
                  setState(() => _tests = widget.service.listTests()),
            );
          }
          final tests = snapshot.data!;
          if (tests.isEmpty) {
            return const EmptyState(
              icon: Icons.science_outlined,
              message: 'No tests yet',
            );
          }
          final children = <Widget>[];
          String? panel;
          for (final test in tests) {
            if (test.panel != panel) {
              panel = test.panel;
              children.add(
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
                  child: Text(
                    panel.isEmpty ? 'Other' : panel,
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ),
              );
            }
            children.add(
              ListTile(
                dense: true,
                title: Text(test.name),
                subtitle: Text(test.code),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) =>
                        TrendPage(service: widget.service, code: test.code),
                  ),
                ),
              ),
            );
          }
          return ListView(children: children);
        },
      ),
    );
  }
}
