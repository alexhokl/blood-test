import 'package:blood_test/format.dart';
import 'package:blood_test/pages/edit_result_page.dart';
import 'package:blood_test/pages/report_detail_page.dart';
import 'package:blood_test/pages/report_list_page.dart';
import 'package:blood_test/pages/trend_page.dart';
import 'package:blood_test/services/blood_test_service.dart';
import 'package:fixnum/fixnum.dart';
import 'package:flutter_helper/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

// The values below are made up. Real results never go into this repository.

class MockService extends Mock implements BloodTestService {}

Result ldl(
  double value, {
  ResultStatus status = ResultStatus.RESULT_STATUS_NORMAL,
}) => Result()
  ..id = Int64(value.round())
  ..testCode = 'ldl_cholesterol'
  ..valueNumber = value
  ..unit = 'mmol/L'
  ..reference = (ReferenceRange()
    ..high = 3.3
    ..text = '<3.3')
  ..status = status;

final tests = [
  Test()
    ..code = 'ldl_cholesterol'
    ..name = 'LDL Cholesterol'
    ..panel = 'Lipid Profile',
  Test()
    ..code = 'blood_group'
    ..name = 'Blood Group'
    ..panel = 'Serology',
];

Report report() => Report()
  ..id = Int64(1)
  ..lab = 'Lab A'
  ..labNumber = '1001'
  ..collectedAt = timestampOf(DateTime(2026, 1, 5, 9, 30))
  ..results.addAll([
    ldl(4.1, status: ResultStatus.RESULT_STATUS_HIGH),
    Result()
      ..id = Int64(2)
      ..testCode = 'blood_group'
      ..valueText = 'O Positive',
  ]);

void main() {
  setUpAll(() {
    registerFallbackValue(Result());
    registerFallbackValue(Int64(0));
  });

  group('format', () {
    test('formatNumber drops trailing zeros', () {
      expect(formatNumber(4.10), '4.1');
      expect(formatNumber(196), '196');
      expect(formatNumber(0.704), '0.704');
    });

    test('formatRange prefers the printed text', () {
      expect(formatRange(ldl(1).reference), '<3.3');
      expect(
        formatRange(
          ReferenceRange()
            ..low = 40
            ..high = 129,
        ),
        '40 - 129',
      );
      expect(formatRange(ReferenceRange()..low = 1.6), '≥ 1.6');
      expect(formatRange(null), '');
    });

    test('formatValue falls back to text', () {
      expect(formatValue(Result()..valueText = 'Negative'), 'Negative');
      expect(formatValue(ldl(2.9)), '2.9');
    });
  });

  test('applyResultFields stores numbers and text', () {
    final result = Result();
    applyResultFields(
      result,
      testCode: 'x',
      value: ' 5.20 ',
      unit: 'mmol/L',
      low: '',
      high: '6',
      rangeText: '<6',
      flag: '',
      comment: '',
    );
    expect(result.hasValueNumber(), isTrue);
    expect(result.valueNumber, 5.2);
    expect(result.reference.hasLow(), isFalse);
    expect(result.reference.high, 6);

    applyResultFields(
      result,
      testCode: 'x',
      value: 'Negative',
      unit: '',
      low: '',
      high: '',
      rangeText: '',
      flag: '',
      comment: '',
    );
    expect(result.hasValueNumber(), isFalse);
    expect(result.valueText, 'Negative');
    expect(result.reference.hasHigh(), isFalse);
  });

  test('seriesByUnit splits units and skips text values', () {
    TrendPoint point(String unit, {bool text = false}) => TrendPoint()
      ..collectedAt = timestampOf(DateTime(2026))
      ..result = (text ? (Result()..valueText = 'n/a') : (ldl(1)..unit = unit));
    final series = seriesByUnit([
      point('g/dL'),
      point('g/L'),
      point('g/dL'),
      point('g/dL', text: true),
    ]);
    expect(series.keys, ['g/dL', 'g/L']);
    expect(series['g/dL'], hasLength(2));
  });

  testWidgets('report list shows newest first with out-of-range counts', (
    tester,
  ) async {
    final service = MockService();
    final older = report()
      ..id = Int64(2)
      ..labNumber = '0999'
      ..collectedAt = timestampOf(DateTime(2025, 6, 1, 8, 0))
      ..results.clear();
    when(service.listReports).thenAnswer((_) async => [older, report()]);

    await tester.pumpWidget(wrapForTest(ReportListPage(service: service)));
    await tester.pumpAndSettle();

    final first = tester.getTopLeft(find.text('2026-01-05 09:30'));
    final second = tester.getTopLeft(find.text('2025-06-01 08:00'));
    expect(first.dy, lessThan(second.dy));
    expect(find.text('1 out of range'), findsOneWidget);
    expect(find.text('Lab A · 1001'), findsOneWidget);
  });

  testWidgets('report list shows an error with retry', (tester) async {
    final service = MockService();
    when(service.listReports).thenThrow(BloodTestException('unavailable'));
    await tester.pumpWidget(wrapForTest(ReportListPage(service: service)));
    await tester.pumpAndSettle();
    expect(find.text('Retry'), findsOneWidget);
  });

  testWidgets('report detail highlights out-of-range values by panel', (
    tester,
  ) async {
    final service = MockService();
    when(() => service.getReport(Int64(1))).thenAnswer((_) async => report());
    when(service.listTests).thenAnswer((_) async => tests);

    await tester.pumpWidget(
      wrapForTest(ReportDetailPage(service: service, reportId: Int64(1))),
    );
    await tester.pumpAndSettle();

    expect(find.text('Lipid Profile'), findsOneWidget);
    expect(find.text('Serology'), findsOneWidget);
    expect(find.text('LDL Cholesterol'), findsOneWidget);
    expect(find.text('4.1 mmol/L'), findsOneWidget);
    expect(find.text('High'), findsOneWidget);
    expect(find.text('O Positive'), findsOneWidget);
    expect(find.text('Range <3.3'), findsOneWidget);

    final value = tester.widget<Text>(find.text('4.1 mmol/L'));
    final context = tester.element(find.text('4.1 mmol/L'));
    expect(value.style?.color, Theme.of(context).colorScheme.error);
  });

  testWidgets('adding a result sends the form fields', (tester) async {
    final service = MockService();
    when(() => service.addResult(any(), any()))
        .thenAnswer((i) async => i.positionalArguments[1] as Result);

    await tester.pumpWidget(
      wrapForTest(
        EditResultPage(service: service, reportId: Int64(1), tests: tests),
      ),
    );
    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('LDL Cholesterol').last);
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextFormField, 'Value'), '2.9');
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Unit'),
      'mmol/L',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Range high'),
      '3.3',
    );
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    final sent =
        verify(() => service.addResult(Int64(1), captureAny())).captured.single
            as Result;
    expect(sent.testCode, 'ldl_cholesterol');
    expect(sent.valueNumber, 2.9);
    expect(sent.reference.high, 3.3);
  });

  testWidgets('trend page plots numeric results and lists them', (
    tester,
  ) async {
    final service = MockService();
    when(() => service.listResultsByTest('ldl_cholesterol')).thenAnswer(
      (_) async => ListResultsByTestResponse()
        ..test = tests.first
        ..points.addAll([
          TrendPoint()
            ..collectedAt = timestampOf(DateTime(2024, 8, 20))
            ..lab = 'Lab A'
            ..result = ldl(4.1, status: ResultStatus.RESULT_STATUS_HIGH),
          TrendPoint()
            ..collectedAt = timestampOf(DateTime(2025, 1, 10))
            ..lab = 'Lab A'
            ..result = ldl(1.4),
        ]),
    );

    await tester.pumpWidget(
      wrapForTest(TrendPage(service: service, code: 'ldl_cholesterol')),
    );
    await tester.pumpAndSettle();

    expect(find.byType(TrendChart), findsOneWidget);
    expect(find.text('2024-08-20'), findsOneWidget);
    expect(find.text('1.4 mmol/L'), findsOneWidget);
  });
}
