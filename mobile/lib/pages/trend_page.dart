import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_helper/ui.dart';
import 'package:material_ui/material_ui.dart';

import '../format.dart';
import '../services/blood_test_service.dart';

/// TrendPage plots the numeric results of one test over time, one chart per
/// unit (values in different units are never converted onto one line), and
/// lists every result below.
class TrendPage extends StatefulWidget {
  const TrendPage({super.key, required this.service, required this.code});

  final BloodTestService service;
  final String code;

  @override
  State<TrendPage> createState() => _TrendPageState();
}

class _TrendPageState extends State<TrendPage> {
  late Future<ListResultsByTestResponse> _data = widget.service
      .listResultsByTest(widget.code);

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<ListResultsByTestResponse>(
      future: _data,
      builder: (context, snapshot) {
        final data = snapshot.data;
        return Scaffold(
          appBar: AppBar(title: Text(data?.test.name ?? 'Trend')),
          body: switch (snapshot) {
            _ when snapshot.connectionState != ConnectionState.done =>
              const LoadingView(),
            _ when snapshot.hasError => ErrorState(
              error: snapshot.error!,
              onRetry: () => setState(
                () => _data = widget.service.listResultsByTest(widget.code),
              ),
            ),
            _ when data!.points.isEmpty => const EmptyState(
              icon: Icons.show_chart,
              message: 'No results for this test',
            ),
            _ => _TrendBody(points: data.points),
          },
        );
      },
    );
  }
}

/// Splits numeric points into one series per unit, keeping their order.
Map<String, List<TrendPoint>> seriesByUnit(List<TrendPoint> points) {
  final series = <String, List<TrendPoint>>{};
  for (final p in points) {
    if (p.result.hasValueNumber()) {
      series.putIfAbsent(p.result.unit, () => []).add(p);
    }
  }
  return series;
}

class _TrendBody extends StatelessWidget {
  const _TrendBody({required this.points});

  final List<TrendPoint> points;

  @override
  Widget build(BuildContext context) {
    final series = seriesByUnit(points);
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 8),
      children: [
        for (final entry in series.entries)
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 8, 24, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (series.length > 1 || entry.key.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(left: 16, bottom: 8),
                    child: Text(entry.key.isEmpty ? 'No unit' : entry.key),
                  ),
                SizedBox(height: 220, child: TrendChart(points: entry.value)),
              ],
            ),
          ),
        const Divider(),
        for (final p in points.reversed)
          ListTile(
            dense: true,
            title: Text(formatCollectedDate(p.collectedAt.toDateTime())),
            subtitle: Text(
              [
                p.lab,
                formatRange(p.result.reference),
              ].where((s) => s.isNotEmpty).join(' · '),
            ),
            trailing: Text(
              [
                formatValue(p.result),
                p.result.unit,
              ].where((s) => s.isNotEmpty).join(' '),
              style: TextStyle(color: statusColor(context, p.result.status)),
            ),
          ),
      ],
    );
  }
}

/// TrendChart draws one series on a time axis. The latest reference range
/// is shaded so the line can be read against it.
class TrendChart extends StatelessWidget {
  const TrendChart({super.key, required this.points});

  final List<TrendPoint> points;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final spots = [
      for (final p in points)
        FlSpot(
          p.collectedAt.toDateTime().millisecondsSinceEpoch.toDouble(),
          p.result.valueNumber,
        ),
    ];
    final range = points.last.result.reference;
    final values = [
      ...spots.map((s) => s.y),
      if (range.hasLow()) range.low,
      if (range.hasHigh()) range.high,
    ];
    var minY = values.reduce((a, b) => a < b ? a : b);
    var maxY = values.reduce((a, b) => a > b ? a : b);
    final pad = (maxY - minY) == 0
        ? (maxY.abs() * 0.1 + 1)
        : (maxY - minY) * 0.15;
    minY = minY - pad < 0 && minY >= 0 ? 0 : minY - pad;
    maxY += pad;

    var minX = spots.first.x;
    var maxX = spots.last.x;
    if (minX == maxX) {
      const day = 86400000.0;
      minX -= 30 * day;
      maxX += 30 * day;
    }

    return LineChart(
      LineChartData(
        minX: minX,
        maxX: maxX,
        minY: minY,
        maxY: maxY,
        rangeAnnotations: RangeAnnotations(
          horizontalRangeAnnotations: [
            if (range.hasLow() || range.hasHigh())
              HorizontalRangeAnnotation(
                y1: range.hasLow() ? range.low : minY,
                y2: range.hasHigh() ? range.high : maxY,
                color: scheme.primary.withValues(alpha: 0.08),
              ),
          ],
        ),
        gridData: const FlGridData(drawVerticalLine: false),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(),
          rightTitles: const AxisTitles(),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 44,
              // The padded bounds are not round numbers and crowd the
              // nearest grid label, so only the grid lines are labelled.
              minIncluded: false,
              maxIncluded: false,
              getTitlesWidget: (value, meta) => SideTitleWidget(
                meta: meta,
                child: Text(
                  formatNumber(double.parse(value.toStringAsFixed(2))),
                  style: const TextStyle(fontSize: 11),
                ),
              ),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 28,
              minIncluded: false,
              maxIncluded: false,
              interval: (maxX - minX) / 3,
              getTitlesWidget: (value, meta) => SideTitleWidget(
                meta: meta,
                child: Text(
                  formatCollectedDate(
                    DateTime.fromMillisecondsSinceEpoch(value.toInt()),
                  ).substring(0, 7),
                  style: const TextStyle(fontSize: 11),
                ),
              ),
            ),
          ),
        ),
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            getTooltipItems: (spots) => [
              for (final s in spots)
                LineTooltipItem(
                  '${formatNumber(s.y)}\n${formatCollectedDate(DateTime.fromMillisecondsSinceEpoch(s.x.toInt()))}',
                  TextStyle(color: scheme.onInverseSurface),
                ),
            ],
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            color: scheme.primary,
            barWidth: 2,
            dotData: FlDotData(
              getDotPainter: (spot, _, _, index) => FlDotCirclePainter(
                radius: 4,
                color: isOutOfRange(points[index].result)
                    ? scheme.error
                    : scheme.primary,
                strokeWidth: 0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
