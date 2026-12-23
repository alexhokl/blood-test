import 'package:fixnum/fixnum.dart';
import 'package:flutter_helper/ui.dart';
import 'package:material_ui/material_ui.dart';

import '../format.dart';
import '../services/blood_test_service.dart';

/// EditResultPage adds a result to a report, or edits or deletes [result].
/// It pops true after a change.
class EditResultPage extends StatefulWidget {
  const EditResultPage({
    super.key,
    required this.service,
    required this.reportId,
    required this.tests,
    this.result,
  });

  final BloodTestService service;
  final Int64 reportId;

  /// The catalogue the test is picked from.
  final List<Test> tests;
  final Result? result;

  @override
  State<EditResultPage> createState() => _EditResultPageState();
}

String _bound(ReferenceRange range, bool low) {
  if (low ? range.hasLow() : range.hasHigh()) {
    return formatNumber(low ? range.low : range.high);
  }
  return '';
}

/// Fills [result] from the form fields. A value that reads as a number is
/// stored as numeric, anything else as text; empty bounds are cleared.
void applyResultFields(
  Result result, {
  required String testCode,
  required String value,
  required String unit,
  required String low,
  required String high,
  required String rangeText,
  required String flag,
  required String comment,
}) {
  result
    ..testCode = testCode
    ..unit = unit.trim()
    ..labFlag = flag.trim()
    ..comment = comment.trim();
  final number = double.tryParse(value.trim());
  if (number != null) {
    result
      ..valueNumber = number
      ..valueText = '';
  } else {
    result
      ..clearValueNumber()
      ..valueText = value.trim();
  }
  final range = ReferenceRange()..text = rangeText.trim();
  final lowNumber = double.tryParse(low.trim());
  final highNumber = double.tryParse(high.trim());
  if (lowNumber != null) {
    range.low = lowNumber;
  }
  if (highNumber != null) {
    range.high = highNumber;
  }
  result.reference = range;
}

class _EditResultPageState extends State<EditResultPage> {
  final _form = GlobalKey<FormState>();
  late String? _testCode = widget.result?.testCode;
  late final _value = TextEditingController(
    text: widget.result == null ? '' : formatValue(widget.result!),
  );
  late final _unit = TextEditingController(text: widget.result?.unit ?? '');
  late final _low = TextEditingController(
    text: _bound(widget.result?.reference ?? ReferenceRange(), true),
  );
  late final _high = TextEditingController(
    text: _bound(widget.result?.reference ?? ReferenceRange(), false),
  );
  late final _rangeText = TextEditingController(
    text: widget.result?.reference.text ?? '',
  );
  late final _flag = TextEditingController(text: widget.result?.labFlag ?? '');
  late final _comment = TextEditingController(
    text: widget.result?.comment ?? '',
  );
  bool _saving = false;

  bool get _isNew => widget.result == null;

  @override
  void dispose() {
    for (final c in [_value, _unit, _low, _high, _rangeText, _flag, _comment]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _run(Future<void> Function() action) async {
    setState(() => _saving = true);
    try {
      await action();
      if (mounted) {
        Navigator.of(context).pop(true);
      }
    } on BloodTestException catch (e) {
      if (mounted) {
        setState(() => _saving = false);
        showMessage(context, e.message);
      }
    }
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) {
      return;
    }
    final result = widget.result?.deepCopy() ?? Result();
    applyResultFields(
      result,
      testCode: _testCode!,
      value: _value.text,
      unit: _unit.text,
      low: _low.text,
      high: _high.text,
      rangeText: _rangeText.text,
      flag: _flag.text,
      comment: _comment.text,
    );
    await _run(
      () => _isNew
          ? widget.service.addResult(widget.reportId, result)
          : widget.service.updateResult(result),
    );
  }

  Future<void> _delete() async {
    final confirmed = await confirmDialog(
      context,
      title: 'Delete this result?',
    );
    if (confirmed && mounted) {
      await _run(() => widget.service.deleteResult(widget.result!.id));
    }
  }

  String? _number(String? value) {
    final text = (value ?? '').trim();
    return text.isEmpty || double.tryParse(text) != null
        ? null
        : 'Not a number';
  }

  @override
  Widget build(BuildContext context) {
    final tests = [...widget.tests]..sort((a, b) => a.name.compareTo(b.name));
    return Scaffold(
      appBar: AppBar(
        title: Text(_isNew ? 'Add result' : 'Edit result'),
        actions: [
          if (!_isNew)
            IconButton(
              tooltip: 'Delete result',
              icon: const Icon(Icons.delete_outline),
              onPressed: _saving ? null : _delete,
            ),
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
            DropdownButtonFormField<String>(
              initialValue: _testCode,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Test',
                border: OutlineInputBorder(),
              ),
              items: [
                for (final t in tests)
                  DropdownMenuItem(value: t.code, child: Text(t.name)),
              ],
              onChanged: (code) => setState(() => _testCode = code),
              validator: (code) => code == null ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: TextFormField(
                    controller: _value,
                    decoration: const InputDecoration(
                      labelText: 'Value',
                      helperText: 'A number, or text such as "Negative"',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) =>
                        (v ?? '').trim().isEmpty ? 'Required' : null,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  flex: 2,
                  child: TextFormField(
                    controller: _unit,
                    decoration: const InputDecoration(
                      labelText: 'Unit',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _low,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Range low',
                      border: OutlineInputBorder(),
                    ),
                    validator: _number,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    controller: _high,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Range high',
                      border: OutlineInputBorder(),
                    ),
                    validator: _number,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _rangeText,
              decoration: const InputDecoration(
                labelText: 'Range as printed',
                helperText: 'e.g. <5.2 or 40 - 129',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _flag,
              decoration: const InputDecoration(
                labelText: 'Lab flag',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _comment,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Comment',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
