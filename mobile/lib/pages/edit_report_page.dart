import 'package:flutter_helper/ui.dart';
import 'package:material_ui/material_ui.dart';

import '../format.dart';
import '../services/blood_test_service.dart';
import 'report_detail_page.dart';

/// EditReportPage creates a report, or edits the header of [report]. Results
/// are added on the report's page afterwards. It pops true after saving.
class EditReportPage extends StatefulWidget {
  const EditReportPage({super.key, required this.service, this.report});

  final BloodTestService service;
  final Report? report;

  @override
  State<EditReportPage> createState() => _EditReportPageState();
}

class _EditReportPageState extends State<EditReportPage> {
  final _form = GlobalKey<FormState>();
  late final _lab = TextEditingController(text: widget.report?.lab ?? '');
  late final _labNumber = TextEditingController(
    text: widget.report?.labNumber ?? '',
  );
  late final _specimen = TextEditingController(
    text: widget.report?.specimen ?? 'Blood',
  );
  late final _sourceFile = TextEditingController(
    text: widget.report?.sourceFile ?? '',
  );
  late final _notes = TextEditingController(text: widget.report?.notes ?? '');
  late DateTime _collected =
      widget.report?.collectedAt.toDateTime().toLocal() ?? DateTime.now();
  bool _saving = false;

  bool get _isNew => widget.report == null;

  @override
  void dispose() {
    for (final c in [_lab, _labNumber, _specimen, _sourceFile, _notes]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _pickCollected() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _collected,
      firstDate: DateTime(1990),
      lastDate: DateTime.now().add(const Duration(days: 1)),
    );
    if (date == null || !mounted) {
      return;
    }
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_collected),
    );
    setState(() {
      _collected = DateTime(
        date.year,
        date.month,
        date.day,
        time?.hour ?? _collected.hour,
        time?.minute ?? _collected.minute,
      );
    });
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) {
      return;
    }
    final report = (widget.report?.deepCopy() ?? Report())
      ..lab = _lab.text.trim()
      ..labNumber = _labNumber.text.trim()
      ..specimen = _specimen.text.trim()
      ..sourceFile = _sourceFile.text.trim()
      ..notes = _notes.text.trim()
      ..collectedAt = timestampOf(_collected);
    setState(() => _saving = true);
    try {
      if (_isNew) {
        final created = await widget.service.createReport(report);
        if (!mounted) {
          return;
        }
        // A new report has no results yet, so go straight to its page.
        await Navigator.of(context).pushReplacement(
          MaterialPageRoute<bool>(
            builder: (_) =>
                ReportDetailPage(service: widget.service, reportId: created.id),
          ),
        );
      } else {
        report.results.clear();
        await widget.service.updateReport(report);
        if (mounted) {
          Navigator.of(context).pop(true);
        }
      }
    } on BloodTestException catch (e) {
      if (mounted) {
        setState(() => _saving = false);
        showMessage(context, e.message);
      }
    }
  }

  String? _required(String? value) =>
      (value ?? '').trim().isEmpty ? 'Required' : null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isNew ? 'New report' : 'Edit report'),
        actions: [
          TextButton(
            onPressed: _saving ? null : _save,
            child: const Text('Save'),
          ),
        ],
      ),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Collected'),
              subtitle: Text(formatCollected(_collected)),
              trailing: const Icon(Icons.event),
              onTap: _pickCollected,
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _lab,
              decoration: const InputDecoration(
                labelText: 'Lab',
                border: OutlineInputBorder(),
              ),
              validator: _required,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _labNumber,
              decoration: const InputDecoration(
                labelText: 'Lab number',
                border: OutlineInputBorder(),
              ),
              validator: _required,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _specimen,
              decoration: const InputDecoration(
                labelText: 'Specimen',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _sourceFile,
              decoration: const InputDecoration(
                labelText: 'Source file',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _notes,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Notes',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
