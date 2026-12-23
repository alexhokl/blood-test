import 'package:flutter_helper/ui.dart';
import 'package:material_ui/material_ui.dart';

import '../format.dart';
import '../services/blood_test_service.dart';
import 'edit_report_page.dart';
import 'report_detail_page.dart';
import 'settings_page.dart';
import 'test_list_page.dart';

/// ReportListPage lists the reports, newest first.
class ReportListPage extends StatefulWidget {
  const ReportListPage({super.key, this.service});

  /// Injected by tests; otherwise built from the settings.
  final BloodTestService? service;

  @override
  State<ReportListPage> createState() => _ReportListPageState();
}

class _ReportListPageState extends State<ReportListPage> {
  BloodTestService? _service;
  late Future<List<Report>> _reports;

  @override
  void initState() {
    super.initState();
    _reports = _load();
  }

  Future<BloodTestService> _getService() async =>
      _service = widget.service ?? await Backend.buildService();

  Future<List<Report>> _load() async {
    final service = await _getService();
    final reports = await service.listReports();
    return reports.reversed.toList();
  }

  void _refresh() => setState(() => _reports = _load());

  Future<void> _open(Widget Function(BloodTestService service) page) async {
    final service = _service ?? await _getService();
    if (!mounted) {
      return;
    }
    await Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => page(service)));
    _refresh();
  }

  Future<void> _openSettings() async {
    await Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => const SettingsPage()));
    if (widget.service == null) {
      await _service?.shutdown();
      _service = null;
    }
    _refresh();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Blood tests'),
        actions: [
          IconButton(
            tooltip: 'Tests',
            icon: const Icon(Icons.show_chart),
            onPressed: () => _open((s) => TestListPage(service: s)),
          ),
          IconButton(
            tooltip: 'Settings',
            icon: const Icon(Icons.settings),
            onPressed: _openSettings,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'New report',
        onPressed: () => _open((s) => EditReportPage(service: s)),
        child: const Icon(Icons.add),
      ),
      body: RefreshIndicator(
        onRefresh: () async => _refresh(),
        child: FutureBuilder<List<Report>>(
          future: _reports,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const LoadingView();
            }
            if (snapshot.hasError) {
              return ErrorState(error: snapshot.error!, onRetry: _refresh);
            }
            final reports = snapshot.data!;
            if (reports.isEmpty) {
              return const EmptyState(
                icon: Icons.bloodtype_outlined,
                message: 'No reports yet',
              );
            }
            return ListView.separated(
              itemCount: reports.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, index) => _ReportTile(
                report: reports[index],
                onTap: () => _open(
                  (s) =>
                      ReportDetailPage(service: s, reportId: reports[index].id),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ReportTile extends StatelessWidget {
  const _ReportTile({required this.report, required this.onTap});

  final Report report;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final outOfRange = outOfRangeCount(report);
    return ListTile(
      title: Text(formatCollected(report.collectedAt.toDateTime())),
      subtitle: Text('${report.lab} · ${report.labNumber}'),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            report.results.length == 1
                ? '1 result'
                : '${report.results.length} results',
          ),
          if (outOfRange > 0)
            Text(
              '$outOfRange out of range',
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
        ],
      ),
      onTap: onTap,
    );
  }
}
