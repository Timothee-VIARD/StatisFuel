import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/widget.dart';
import 'package:statisfuel/i18n/strings.g.dart';

import 'chart_config.dart';
import 'chart_data.dart';
import 'chart_helpers.dart';

/// Generic statistics chart: draws any [ChartConfig] (line or bar chart, one
/// or several series) from the fill-ups, in a card with its legend.
///
/// The X axis is month based for every chart, so that all charts of the page
/// read the same way (see `chart_helpers.dart`).
class StatChart extends StatelessWidget {
  final ChartConfig config;
  final List<Consumption> data;

  /// Start of the period (null: everything).
  final DateTime? from;

  /// End of the period (null: the last fill-up).
  final DateTime? to;

  /// Optional widget in the card header (e.g. edit menu).
  final Widget? action;

  const StatChart({
    super.key,
    required this.config,
    required this.data,
    this.from,
    this.to,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    final style = ChartStyle.of(context);
    final seriesData = [
      for (final series in config.series)
        computeSeries(series, data, kind: config.kind, from: from, to: to),
    ];
    final isEmpty = seriesData.every((series) => series.isEmpty);
    final average = config.showAverageLine ? _average(seriesData.first) : null;
    // X is a month position for lines and a month key for bars: the slope
    // is per month in both cases.
    final trends = [
      for (final series in seriesData)
        series.series.showTrend
            ? linearTrend<ChartPoint>(
                series.visiblePoints,
                xOf: (point) => point.x,
                yOf: (point) => point.y,
              )
            : null,
    ];

    return TVCard(
      title: (_) => config.title,
      action: action,
      content: isEmpty
          ? const ChartEmptyMessage()
          : Column(
              spacing: 12,
              children: [
                AspectRatio(
                  aspectRatio: 1.6,
                  child: config.kind == ChartKind.line
                      ? _LineChart(
                          config: config,
                          seriesData: seriesData,
                          trends: trends,
                          average: average,
                          from: from,
                          to: to,
                          style: style,
                        )
                      : LayoutBuilder(
                          builder: (context, constraints) => _BarChart(
                            config: config,
                            seriesData: seriesData,
                            trends: trends,
                            average: average,
                            width: constraints.maxWidth,
                            style: style,
                          ),
                        ),
                ),
                _Legend(
                  config: config,
                  trends: trends,
                  average: average,
                  style: style,
                ),
              ],
            ),
    );
  }

  /// Average of the visible values of [series] (months without fill-up
  /// count as 0 for monthly sums).
  static double? _average(SeriesData series) {
    final values = series.visiblePoints.map((point) => point.y).toList();
    return values.isEmpty
        ? null
        : values.reduce((a, b) => a + b) / values.length;
  }
}

Color _seriesColor(ChartStyle style, ChartSeries series) {
  final color = style.seriesColor(series.colorIndex);
  return series.style == SeriesStyle.light
      ? color.withValues(alpha: 0.45)
      : color;
}

/// Y axis bounds and interval, with integer steps when the first metric
/// counts things (e.g. fill-ups).
({double min, double max, double interval}) _yBounds(
  ChartConfig config,
  Iterable<double> values,
) {
  final isInteger = config.series.first.metric.isInteger;
  if (config.kind == ChartKind.bar || config.yFromZero) {
    final maxValue = max(values.fold<double>(0, max), isInteger ? 1.0 : 0.1);
    var interval = niceInterval(maxValue);
    if (isInteger) {
      interval = max(1, interval.roundToDouble());
    }
    final upper = max(1, ((maxValue * 1.1) / interval).ceil()) * interval;
    return (min: 0, max: upper, interval: interval);
  }
  final bounds = paddedBounds(values);
  if (!isInteger || bounds.interval >= 1) {
    return bounds;
  }
  return (
    min: bounds.min.floorToDouble(),
    max: max(bounds.max.ceilToDouble(), bounds.min.floorToDouble() + 1),
    interval: 1,
  );
}

String _pointLabel(BuildContext context, ChartSeries series, DateTime date) =>
    series.aggregation.isMonthly
        ? monthYearLabel(context, date)
        : fullDateLabel(context, date);

TextStyle _tooltipStyle(ChartStyle style, {bool bold = false}) => TextStyle(
      color: style.tooltipText,
      fontSize: 12,
      fontWeight: bold ? FontWeight.bold : FontWeight.normal,
    );

HorizontalLine _averageLine(ChartStyle style, double average) => HorizontalLine(
      y: average,
      color: style.accent,
      strokeWidth: 1.5,
      dashArray: const [6, 4],
    );

/// Dashed segment of [trend] between [fromX] and [toX].
LineChartBarData _trendBar(
  ChartStyle style,
  ChartSeries series,
  Trend trend,
  double fromX,
  double toX,
) {
  return LineChartBarData(
    spots: [
      FlSpot(fromX, trend.valueAt(fromX)),
      FlSpot(toX, trend.valueAt(toX)),
    ],
    color: style.seriesColor(series.colorIndex).withValues(alpha: 0.9),
    barWidth: 1.5,
    dashArray: const [6, 4],
    dotData: const FlDotData(show: false),
  );
}

/// Trend segments of the series that have one, over their visible range.
List<LineChartBarData> _trendBars(
  ChartStyle style,
  List<SeriesData> seriesData,
  List<Trend?> trends,
) {
  return [
    for (var i = 0; i < seriesData.length; i++)
      if (trends[i] != null && !seriesData[i].isEmpty)
        _trendBar(
          style,
          seriesData[i].series,
          trends[i]!,
          seriesData[i].visiblePoints.map((point) => point.x).reduce(min),
          seriesData[i].visiblePoints.map((point) => point.x).reduce(max),
        ),
  ];
}

SideTitles _leftTitles(
  BuildContext context,
  ChartConfig config,
  ChartStyle style,
  ({double min, double max, double interval}) bounds,
) {
  final metric = config.series.first.metric;
  return SideTitles(
    showTitles: true,
    interval: bounds.interval,
    reservedSize: yAxisReservedSize(
      context,
      min: bounds.min,
      max: bounds.max,
      interval: bounds.interval,
      format: metric.formatAxis,
      style: style.labelStyle,
    ),
    getTitlesWidget: (value, meta) => SideTitleWidget(
      meta: meta,
      child: Text(metric.formatAxis(value), style: style.labelStyle),
    ),
  );
}

class _LineChart extends StatelessWidget {
  final ChartConfig config;
  final List<SeriesData> seriesData;

  /// Trend of each series (null: no trend), drawn after the series.
  final List<Trend?> trends;
  final double? average;
  final DateTime? from;
  final DateTime? to;
  final ChartStyle style;

  const _LineChart({
    required this.config,
    required this.seriesData,
    required this.trends,
    required this.average,
    required this.from,
    required this.to,
    required this.style,
  });

  @override
  Widget build(BuildContext context) {
    final nonEmpty = seriesData.where((series) => !series.isEmpty).toList();
    final trendBars = _trendBars(style, seriesData, trends);
    final bounds = _yBounds(
      config,
      [
        for (final series in nonEmpty) ...series.points.map((p) => p.y),
        for (final bar in trendBars) ...bar.spots.map((spot) => spot.y),
        if (average != null) average!,
      ],
    );
    // No horizontal margin: the axis goes from the period start (or the
    // first point for "all") to today (or the last point for "all"). No
    // clipping either, so that the edge dots stay whole: they overflow into
    // the empty strip reserved on the right.
    final minX = from != null
        ? monthPositionOf(from!)
        : nonEmpty.map((series) => series.points.first.x).reduce(min);
    final maxX = max(
      max(
        nonEmpty.map((series) => series.points.last.x).reduce(max),
        to != null ? monthPositionOf(to!) : 0.0,
      ),
      minX + 0.5,
    );
    final step = monthLabelStep(maxX - minX);
    final firstLabel = (minX.ceil() / step).ceil() * step;
    // Only the first main series gets a filled area, to keep it readable.
    final areaSeries = config.series.indexWhere(
      (series) => series.style == SeriesStyle.main,
    );
    final lineBars = [
      for (var i = 0; i < seriesData.length; i++)
        _lineBar(seriesData[i], showArea: i == areaSeries),
      // After the series: their indexes are >= seriesData.length, which is
      // how the touch callbacks ignore them.
      ...trendBars,
    ];

    return LineChart(
      LineChartData(
        minX: minX,
        maxX: maxX,
        minY: bounds.min,
        maxY: bounds.max,
        gridData: style.gridData(yInterval: bounds.interval),
        borderData: style.borderData,
        extraLinesData: ExtraLinesData(
          horizontalLines: [
            if (average != null) _averageLine(style, average!),
          ],
        ),
        lineBarsData: lineBars,
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(),
          rightTitles: chartRightTitles,
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: 1,
              reservedSize: 32,
              getTitlesWidget: (value, meta) {
                final key = value.round();
                final isMonthStart = (value - key).abs() < 1e-6;
                if (!isMonthStart || !isLabelledMonth(key, step)) {
                  return const SizedBox.shrink();
                }
                return SideTitleWidget(
                  meta: meta,
                  fitInside: SideTitleFitInsideData.fromTitleMeta(meta),
                  child: Text(
                    monthAxisLabel(
                      context,
                      key,
                      isFirstLabel: key == firstLabel,
                      step: step,
                    ),
                    textAlign: TextAlign.center,
                    style: style.labelStyle,
                  ),
                );
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: _leftTitles(context, config, style, bounds),
          ),
        ),
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            fitInsideHorizontally: true,
            fitInsideVertically: true,
            maxContentWidth: 200,
            tooltipBorderRadius: BorderRadius.circular(8),
            tooltipPadding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            getTooltipColor: (_) => style.tooltipBackground,
            getTooltipItems: (touchedSpots) =>
                _tooltipItems(context, touchedSpots),
          ),
          getTouchedSpotIndicator: (bar, indexes) {
            final barIndex = lineBars.indexOf(bar);
            if (barIndex < 0 || barIndex >= seriesData.length) {
              // Trend lines have no touch indicator.
              return [for (final _ in indexes) null];
            }
            final hasLeadingPoint = seriesData[barIndex].hasLeadingPoint;
            return indexes
                .map(
                  (index) => hasLeadingPoint && index == 0
                      ? null
                      : TouchedSpotIndicatorData(
                          FlLine(color: style.border, strokeWidth: 1),
                          FlDotData(
                            getDotPainter: (spot, percent, bar, index) =>
                                FlDotCirclePainter(
                              radius: 4,
                              color: bar.color ?? style.primary,
                              strokeWidth: 2,
                              strokeColor: style.tooltipText,
                            ),
                          ),
                        ),
                )
                .toList();
          },
        ),
      ),
    );
  }

  LineChartBarData _lineBar(SeriesData data, {required bool showArea}) {
    final series = data.series;
    final color = style.seriesColor(series.colorIndex);
    final isLight = series.style == SeriesStyle.light;
    // Raw values and monthly values show their dots; per fill-up averages
    // are a smooth line.
    final showDots = isLight || series.aggregation.isMonthly;

    return LineChartBarData(
      spots: [for (final point in data.points) FlSpot(point.x, point.y)],
      // Not curved: with fill-ups very close to each other followed by a
      // long gap, the Bézier curve loops backwards.
      barWidth: isLight ? 1 : 3,
      isStrokeJoinRound: true,
      isStrokeCapRound: true,
      color: isLight ? color.withValues(alpha: 0.25) : color,
      dotData: FlDotData(
        show: showDots,
        checkToShowDot: (spot, bar) =>
            !data.hasLeadingPoint || spot != bar.spots.first,
        getDotPainter: (spot, percent, bar, index) => FlDotCirclePainter(
          radius: isLight ? 2.5 : 3,
          color: isLight ? color.withValues(alpha: 0.45) : color,
        ),
      ),
      belowBarData: BarAreaData(
        show: showArea,
        gradient: LinearGradient(
          colors: [
            color.withValues(alpha: 0.25),
            color.withValues(alpha: 0.02),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
    );
  }

  /// A single bubble: date of the first touched point, then the value of
  /// each touched series.
  List<LineTooltipItem?> _tooltipItems(
    BuildContext context,
    List<LineBarSpot> touchedSpots,
  ) {
    final visible = touchedSpots
        .where(
          (spot) =>
              spot.barIndex < seriesData.length &&
              !(seriesData[spot.barIndex].hasLeadingPoint &&
                  spot.spotIndex == 0),
        )
        .toList();
    if (visible.isEmpty) {
      return List.filled(touchedSpots.length, null);
    }
    final first = seriesData[visible.first.barIndex];
    final header = _pointLabel(
      context,
      first.series,
      first.points[visible.first.spotIndex].date,
    );
    final showLabels = seriesData.length > 1;

    final item = LineTooltipItem(
      '$header\n',
      _tooltipStyle(style),
      children: [
        for (var i = 0; i < visible.length; i++)
          TextSpan(
            text: [
              if (showLabels)
                '${seriesData[visible[i].barIndex].series.displayLabel} : ',
              seriesData[visible[i].barIndex]
                  .series
                  .metric
                  .format(visible[i].y),
              if (i < visible.length - 1) '\n',
            ].join(),
            style: _tooltipStyle(style, bold: i == 0),
          ),
      ],
    );
    // fl_chart expects one entry per touched spot: the bubble is attached
    // to the first visible one.
    final itemIndex = touchedSpots.indexOf(visible.first);
    return [
      for (var i = 0; i < touchedSpots.length; i++)
        i == itemIndex ? item : null,
    ];
  }
}

class _BarChart extends StatelessWidget {
  final ChartConfig config;
  final List<SeriesData> seriesData;
  final List<Trend?> trends;
  final double? average;
  final double width;
  final ChartStyle style;

  const _BarChart({
    required this.config,
    required this.seriesData,
    required this.trends,
    required this.average,
    required this.width,
    required this.style,
  });

  @override
  Widget build(BuildContext context) {
    // Every month of the range gets a slot, even without value, so that
    // the bars and the month labels stay evenly spaced.
    final keys = [
      for (final series in seriesData)
        for (final point in series.points) point.x.round(),
    ];
    final months = [
      for (var key = keys.reduce(min); key <= keys.reduce(max); key++) key,
    ];
    double valueOf(SeriesData series, int month) =>
        series.points.where((p) => p.x.round() == month).firstOrNull?.y ?? 0;

    final trendBars = _trendBars(style, seriesData, trends);
    final bounds = _yBounds(
      config,
      [
        for (final series in seriesData) ...series.points.map((p) => p.y),
        for (final bar in trendBars) ...bar.spots.map((spot) => spot.y),
        if (average != null) average!,
      ],
    );
    final step = monthLabelStep(months.length.toDouble() - 1);
    final firstLabel = months.firstWhere(
      (key) => isLabelledMonth(key, step),
      orElse: () => months.first,
    );
    final leftTitles = _leftTitles(context, config, style, bounds);
    final slot =
        (width - leftTitles.reservedSize - chartSideMargin) / months.length;
    final rodWidth = (slot * 0.65 / seriesData.length).clamp(2.0, 22.0);
    final showLabels = seriesData.length > 1;

    final barChart = BarChart(
      BarChartData(
        minY: 0,
        maxY: bounds.max,
        alignment: BarChartAlignment.spaceAround,
        gridData: style.gridData(yInterval: bounds.interval),
        borderData: style.borderData,
        extraLinesData: ExtraLinesData(
          horizontalLines: [
            if (average != null) _averageLine(style, average!),
          ],
        ),
        barGroups: [
          for (final month in months)
            BarChartGroupData(
              x: month,
              barsSpace: 2,
              barRods: [
                for (final series in seriesData)
                  BarChartRodData(
                    toY: valueOf(series, month),
                    width: rodWidth,
                    color: _seriesColor(style, series.series),
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(min(4, rodWidth / 2)),
                    ),
                  ),
              ],
            ),
        ],
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(),
          rightTitles: chartRightTitles,
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 32,
              getTitlesWidget: (value, meta) {
                final key = value.round();
                if (months.length > 2 && !isLabelledMonth(key, step)) {
                  return const SizedBox.shrink();
                }
                return SideTitleWidget(
                  meta: meta,
                  child: Text(
                    monthAxisLabel(
                      context,
                      key,
                      isFirstLabel: key == firstLabel,
                      step: step,
                    ),
                    textAlign: TextAlign.center,
                    softWrap: false,
                    overflow: TextOverflow.visible,
                    style: style.labelStyle,
                  ),
                );
              },
            ),
          ),
          leftTitles: AxisTitles(sideTitles: leftTitles),
        ),
        barTouchData: BarTouchData(
          touchTooltipData: BarTouchTooltipData(
            fitInsideHorizontally: true,
            fitInsideVertically: true,
            maxContentWidth: 200,
            tooltipBorderRadius: BorderRadius.circular(8),
            tooltipPadding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            getTooltipColor: (_) => style.tooltipBackground,
            getTooltipItem: (group, groupIndex, rod, rodIndex) {
              final series = seriesData[rodIndex].series;
              return BarTooltipItem(
                '${monthYearLabel(context, dateFromMonthKey(group.x))}\n',
                _tooltipStyle(style),
                children: [
                  TextSpan(
                    text: [
                      if (showLabels) '${series.displayLabel} : ',
                      series.metric.format(rod.toY),
                    ].join(),
                    style: _tooltipStyle(style, bold: true),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
    if (trendBars.isEmpty) {
      return barChart;
    }

    // fl_chart cannot draw sloped lines on a bar chart: the trends are drawn
    // by a transparent line chart on top, with the same plot area (same
    // reserved titles) and an X scale where month `key` is the center of
    // its group (groups are evenly spread with `spaceAround`).
    return Stack(
      children: [
        barChart,
        IgnorePointer(
          child: LineChart(
            LineChartData(
              minX: months.first - 0.5,
              maxX: months.last + 0.5,
              minY: 0,
              maxY: bounds.max,
              gridData: const FlGridData(show: false),
              borderData: FlBorderData(show: false),
              lineTouchData: const LineTouchData(enabled: false),
              lineBarsData: trendBars,
              titlesData: FlTitlesData(
                topTitles: const AxisTitles(),
                rightTitles: chartRightTitles,
                bottomTitles: const AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 32,
                    getTitlesWidget: _noTitle,
                  ),
                ),
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: leftTitles.reservedSize,
                    getTitlesWidget: _noTitle,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

Widget _noTitle(double value, TitleMeta meta) => const SizedBox.shrink();

class _Legend extends StatelessWidget {
  final ChartConfig config;
  final List<Trend?> trends;
  final double? average;
  final ChartStyle style;

  const _Legend({
    required this.config,
    required this.trends,
    required this.average,
    required this.style,
  });

  @override
  Widget build(BuildContext context) {
    final showSeries = config.series.length > 1;
    final hasTrend = trends.any((trend) => trend != null);
    if (!showSeries && average == null && !hasTrend) {
      return const SizedBox.shrink();
    }
    return Wrap(
      spacing: 16,
      runSpacing: 4,
      alignment: WrapAlignment.center,
      children: [
        if (showSeries)
          for (final series in config.series)
            ChartLegendItem(
              color: _seriesColor(style, series),
              label: series.displayLabel,
            ),
        for (var i = 0; i < config.series.length; i++)
          if (trends[i] != null)
            ChartLegendItem(
              color: style.seriesColor(config.series[i].colorIndex),
              dashed: true,
              label: t.statistics.chart.trendLegend(
                value: _signed(config.series[i].metric, trends[i]!.slope),
              ),
            ),
        if (average != null)
          ChartLegendItem(
            color: style.accent,
            dashed: true,
            label: '${t.statistics.average} : '
                '${config.series.first.metric.format(average!, precise: true)}',
          ),
      ],
    );
  }
}

/// Slope with its sign, e.g. "+0,03 L/100km".
String _signed(ChartMetric metric, double value) =>
    '${value > 0 ? '+' : ''}${metric.format(value, precise: true)}';
