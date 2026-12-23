import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import 'services/blood_test_service.dart';

/// Formats a number without trailing zeros (4.10 → 4.1, 196.0 → 196).
String formatNumber(double value) {
  if (value == value.roundToDouble()) {
    return value.toStringAsFixed(0);
  }
  var text = value.toStringAsFixed(4);
  text = text.replaceFirst(RegExp(r'0+$'), '');
  return text.replaceFirst(RegExp(r'\.$'), '');
}

/// The value of a result: the number when there is one, else the text.
String formatValue(Result result) => result.hasValueNumber()
    ? formatNumber(result.valueNumber)
    : result.valueText;

/// The reference range, as the lab printed it when known.
String formatRange(ReferenceRange? range) {
  if (range == null) {
    return '';
  }
  if (range.text.isNotEmpty) {
    return range.text;
  }
  if (range.hasLow() && range.hasHigh()) {
    return '${formatNumber(range.low)} - ${formatNumber(range.high)}';
  }
  if (range.hasLow()) {
    return '≥ ${formatNumber(range.low)}';
  }
  if (range.hasHigh()) {
    return '≤ ${formatNumber(range.high)}';
  }
  return '';
}

bool isOutOfRange(Result result) =>
    result.status == ResultStatus.RESULT_STATUS_HIGH ||
    result.status == ResultStatus.RESULT_STATUS_LOW;

/// A short label for the status, or null when it is in range or unknown.
String? statusLabel(ResultStatus status) => switch (status) {
  ResultStatus.RESULT_STATUS_HIGH => 'High',
  ResultStatus.RESULT_STATUS_LOW => 'Low',
  _ => null,
};

/// The colour an out-of-range value is shown in.
Color? statusColor(BuildContext context, ResultStatus status) =>
    statusLabel(status) == null ? null : Theme.of(context).colorScheme.error;

String formatCollected(DateTime time) =>
    DateFormat('yyyy-MM-dd HH:mm').format(time.toLocal());

String formatCollectedDate(DateTime time) =>
    DateFormat('yyyy-MM-dd').format(time.toLocal());

int outOfRangeCount(Report report) => report.results.where(isOutOfRange).length;
