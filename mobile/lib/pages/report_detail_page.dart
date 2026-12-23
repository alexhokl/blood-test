import 'package:fixnum/fixnum.dart';
import 'package:flutter_helper/ui.dart';
import 'package:material_ui/material_ui.dart';

import '../format.dart';
import '../services/blood_test_service.dart';
import 'edit_report_page.dart';
import 'edit_result_page.dart';
import 'trend_page.dart';

/// ReportDetailPage shows a report and its results against the reference
/// ranges, grouped by panel. Out-of-range values are highlighted.
class ReportDetailPage extends StatefulWidget {
  const ReportDetailPage({
    super.key,
    required this.service,
    required this.reportId,
  });

  final BloodTestService service;
  final Int64 reportId;

  @override
  State<ReportDetailPage> createState() => _ReportDetailPageState();
}

class _ReportData {
  _ReportData(this.report, this.tests);

  final Report report;
  final Map<String, Test> tests;
}

class _ReportDetailPageState extends State<ReportDetailPage> {
  late Future<_ReportData> _data;

  @override
  void initState() {
    super.initState();
    _data = _load();
  }

  Future<_ReportData> _load() async {
    final results = await Future.wait([
      widget.service.getReport(widget.reportId),
      widget.service.listTests(),
    ]);
    final tests = {for (final t in results[1] as List<Test>) t.code: t};
    return _ReportData(results[0] as Report, tests);
  }

  void _refresh() => setState(() => _data = _load());

  Future<void> _push(Widget page) async {
    final changed = await Navigator.of(context)
        .push<bool>(MaterialPageRoute(builder: (_) => page));
    if (changed ?? false) {
      _refresh();
    }
  }

  Future<void> _delete(Report report) async {
    final confirmed = await confirmDialog(
      context,
      title: 'Delete this report?',
      message:
          'The report and its ${report.results.length} results are deleted.',
    );
    if (!confirmed || !mounted) {
      return;
    }
    try {
      await widget.service.deleteReport(report.id);
      if (mounted) {
        Navigator.of(context).pop(true);
      }
    } on BloodTestException catch (e) {
      if (mounted) {
        showMessage(context, e.message);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<_ReportData>(
      future: _data,
      builder: (context, snapshot) {
        final data = snapshot.data;
        return Scaffold(
          appBar: AppBar(
            title: const Text('Report'),
            actions: [
              if (data != null) ...[
                IconButton(
                  tooltip: 'Edit report',
                  icon: const Icon(Icons.edit),
                  onPressed: () => _push(
                    EditReportPage(
                      service: widget.service,
                      report: data.report,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'Delete report',
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => _delete(data.report),
                ),
              ],
            ],
          ),
          floatingActionButton: data == null
              ? null
              : FloatingActionButton(
                  tooltip: 'Add result',
                  onPressed: () => _push(
                    EditResultPage(
                      service: widget.service,
                      reportId: data.report.id,
                      tests: data.tests.values.toList(),
                    ),
                  ),
                  child: const Icon(Icons.add),
                ),
          body: switch (snapshot) {
            _ when snapshot.connectionState != ConnectionState.done =>
              const LoadingView(),
            _ when snapshot.hasError => ErrorState(
              error: snapshot.error!,
              onRetry: _refresh,
            ),
            _ => _ReportBody(
              data: data!,
              onEditResult: (result) => _push(
                EditResultPage(
                  service: widget.service,
                  reportId: data.report.id,
                  tests: data.tests.values.toList(),
                  result: result,
                ),
              ),
              onTrend: (code) =>
                  _push(TrendPage(service: widget.service, code: code)),
            ),
          },
        );
      },
    );
  }
}

class _ReportBody extends StatelessWidget {
  const _ReportBody({
    required this.data,
    required this.onEditResult,
    required this.onTrend,
  });

  final _ReportData data;
  final void Function(Result result) onEditResult;
  final void Function(String code) onTrend;

  @override
  Widget build(BuildContext context) {
    final report = data.report;
    final theme = Theme.of(context);

    // Group by panel, keeping the server's order (panel, then name).
    final panels = <String, List<Result>>{};
    for (final r in report.results) {
      final panel = data.tests[r.testCode]?.panel ?? '';
      panels.putIfAbsent(panel, () => []).add(r);
    }

    final header = <(String, String)>[
      ('Collected', formatCollected(report.collectedAt.toDateTime())),
      if (report.hasReportedAt())
        ('Reported', formatCollected(report.reportedAt.toDateTime())),
      ('Lab', report.lab),
      ('Lab number', report.labNumber),
      if (report.specimen.isNotEmpty) ('Specimen', report.specimen),
      if (report.sourceFile.isNotEmpty) ('Source', report.sourceFile),
      if (report.notes.isNotEmpty) ('Notes', report.notes),
    ];

    return ListView(
      padding: const EdgeInsets.only(bottom: 88),
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Table(
            columnWidths: const {0: IntrinsicColumnWidth()},
            children: [
              for (final (label, value) in header)
                TableRow(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 16, bottom: 4),
                      child: Text(label, style: theme.textTheme.labelLarge),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text(value),
                    ),
                  ],
                ),
            ],
          ),
        ),
        if (report.results.isEmpty)
          const Padding(
            padding: EdgeInsets.all(32),
            child: EmptyState(
              icon: Icons.science_outlined,
              message: 'No results yet',
            ),
          ),
        for (final entry in panels.entries) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
            child: Text(
              entry.key.isEmpty ? 'Other' : entry.key,
              style: theme.textTheme.titleSmall?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
          ),
          for (final result in entry.value)
            ResultTile(
              result: result,
              name: data.tests[result.testCode]?.name ?? result.testCode,
              onTap: () => onEditResult(result),
              onTrend: () => onTrend(result.testCode),
            ),
        ],
      ],
    );
  }
}

/// ResultTile shows one result: name, value with unit, and the range.
class ResultTile extends StatelessWidget {
  const ResultTile({
    super.key,
    required this.result,
    required this.name,
    required this.onTap,
    required this.onTrend,
  });

  final Result result;
  final String name;
  final VoidCallback onTap;
  final VoidCallback onTrend;

  @override
  Widget build(BuildContext context) {
    final color = statusColor(context, result.status);
    final label = statusLabel(result.status);
    final range = formatRange(result.reference);
    final value = [
      formatValue(result),
      result.unit,
    ].where((s) => s.isNotEmpty).join(' ');
    return ListTile(
      dense: true,
      title: Text(name),
      subtitle: range.isEmpty ? null : Text('Range $range'),
      onTap: onTap,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                value,
                style: TextStyle(
                  color: color,
                  fontWeight: color == null ? null : FontWeight.bold,
                ),
              ),
              if (label != null)
                Text(label, style: TextStyle(color: color, fontSize: 12)),
            ],
          ),
          IconButton(
            tooltip: 'Trend',
            icon: const Icon(Icons.show_chart),
            onPressed: onTrend,
          ),
        ],
      ),
    );
  }
}
