import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/widget.dart';
import 'package:statisfuel/i18n/strings.g.dart';

import 'chart_config.dart';
import 'chart_data.dart';
import 'chart_helpers.dart';

/// Generic statistics chart: draws any [ChartConfig] from the fill-ups, in a
/// card with its legend.
///
/// - Without bars, the X axis is continuous time; with bars, it is made of
///   month slots and the line series are drawn on a transparent line chart
///   on top of the bars (combined chart).
/// - Series with [ChartSeries.separateScale] are scaled to the height of the
///   main axis and read on a right axis, whose ticks fall on the same grid
///   lines. Tooltips always show the real values.
class StatChart extends StatelessWidget {
  final ChartConfig config;
  final List<Consumption> data;

  /// Start of the period (null: everything).
  final DateTime? from;

  /// End of the period (null: the last fill-up).
  final DateTime? to;

  const StatChart({
    super.key,
    required this.config,
    required this.data,
    this.from,
    this.to,
  });

  @override
  Widget build(BuildContext context) {
    final style = ChartStyle.of(context);
    final monthSlots = config.hasBars;
    final seriesData = [
      for (final series in config.series)
        computeSeries(
          series,
          data,
          monthSlots: monthSlots,
          from: from,
          to: to,
        ),
    ];
    final isEmpty = seriesData.every((series) => series.isEmpty);
    final average = config.showAverageLine ? _average(seriesData.first) : null;
    // X is in months for both layouts: the slope is per month.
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

    if (isEmpty) {
      return TVCard(
        title: (_) => config.title,
        content: const ChartEmptyMessage(),
      );
    }

    final axes = _Axes.compute(
      config: config,
      seriesData: seriesData,
      trends: trends,
      average: average,
      style: style,
    );
    final chartData = _ChartData(
      config: config,
      seriesData: seriesData,
      trends: trends,
      average: average,
      axes: axes,
      style: style,
      lineLength: _lineLength(data),
    );

    return TVCard(
      title: (_) => config.title,
      content: Column(
        spacing: 12,
        children: [
          Column(
            // The top tick label is centred on the top grid line: some
            // room so that the unit does not touch it.
            spacing: 10,
            children: [
              _AxisNames(axes: axes, style: style, title: config.title),
              // A long press on the plot shows the values. Around it (axis
              // labels), it does nothing: it must not open the edit mode of
              // the page when the finger is slightly off the plot.
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                excludeFromSemantics: true,
                onLongPress: () {},
                child: AspectRatio(
                  aspectRatio: 1.6,
                  child: monthSlots
                      ? LayoutBuilder(
                          builder: (context, constraints) => _SlotsChart(
                            data: chartData,
                            width: constraints.maxWidth,
                          ),
                        )
                      : _TimeChart(data: chartData, from: from, to: to),
                ),
              ),
            ],
          ),
          _Legend(data: chartData),
        ],
      ),
    );
  }

  /// Number of spots of every line, whatever the period (see
  /// [_ChartData.lineLength]): at least the number of fill-ups, and of
  /// months from the first fill-up to today.
  static int _lineLength(List<Consumption> data) {
    if (data.isEmpty) {
      return 0;
    }
    final first =
        data.map((c) => c.date).reduce((a, b) => a.isBefore(b) ? a : b);
    final months = monthKeyOf(DateTime.now()) - monthKeyOf(first) + 1;
    return data.length + (months > 0 ? months : 0) + 2;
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

/// Everything computed once and shared by the chart layouts and the legend.
class _ChartData {
  final ChartConfig config;
  final List<SeriesData> seriesData;
  final List<Trend?> trends;
  final double? average;
  final _Axes axes;
  final ChartStyle style;

  /// fl_chart animates a period change by interpolating the spots index by
  /// index from the left. Every line is padded on the left (with copies of
  /// its first spot) to this constant length, so that a given fill-up keeps
  /// the same index from the right: the right side (today) stays still and
  /// the chart zooms around it, the extra points collapsing on the left.
  final int lineLength;

  const _ChartData({
    required this.config,
    required this.seriesData,
    required this.trends,
    required this.average,
    required this.axes,
    required this.style,
    required this.lineLength,
  });

  /// Number of padding spots before the points of [data].
  int padOf(SeriesData data) =>
      data.points.isEmpty ? 0 : max(0, lineLength - data.points.length);

  /// Index in [SeriesData.points] of the spot [spotIndex] of its line.
  int pointIndex(SeriesData data, int spotIndex) =>
      max(0, spotIndex - padOf(data));

  /// The spot is padding or the leading point (only extends the line to the
  /// left border): no dot, no tooltip.
  bool isHiddenSpot(SeriesData data, int spotIndex) =>
      spotIndex < padOf(data) ||
      (data.hasLeadingPoint && spotIndex == padOf(data));

  Color colorOf(ChartSeries series) => style.seriesColor(series.colorIndex);

  /// Y of [y] in the chart coordinates (the main axis ones).
  double chartY(ChartSeries series, double y) => axes.toChart(series, y);

  /// Dashed trend segments over the visible range of their series.
  List<LineChartBarData> trendBars() => [
        for (var i = 0; i < seriesData.length; i++)
          if (trends[i] != null && !seriesData[i].isEmpty)
            _trendBar(seriesData[i].series, trends[i]!, seriesData[i]),
      ];

  LineChartBarData _trendBar(ChartSeries series, Trend trend, SeriesData data) {
    final xs = data.visiblePoints.map((point) => point.x);
    final fromX = xs.reduce(min);
    final toX = xs.reduce(max);
    return LineChartBarData(
      spots: [
        FlSpot(fromX, chartY(series, trend.valueAt(fromX))),
        FlSpot(toX, chartY(series, trend.valueAt(toX))),
      ],
      color: colorOf(series).withValues(alpha: 0.9),
      barWidth: 1.5,
      dashArray: const [6, 4],
      dotData: const FlDotData(show: false),
    );
  }

  /// Line of a line series; [showArea] fills below it.
  LineChartBarData lineBar(SeriesData data, {required bool showArea}) {
    final series = data.series;
    final color = colorOf(series);
    final isLight = series.style == SeriesStyle.light;
    // Raw values and monthly values show their dots; per fill-up averages
    // are a plain line.
    final showDots = isLight || series.aggregation.isMonthly;

    final spots = [
      for (final point in data.points) FlSpot(point.x, chartY(series, point.y)),
    ];
    return LineChartBarData(
      spots: [
        for (var i = 0; i < padOf(data); i++) spots.first,
        ...spots,
      ],
      // Not curved: with fill-ups very close to each other followed by a
      // long gap, the Bézier curve loops backwards.
      barWidth: isLight ? 1 : 3,
      isStrokeJoinRound: true,
      isStrokeCapRound: true,
      color: isLight ? color.withValues(alpha: 0.25) : color,
      dotData: FlDotData(
        show: showDots,
        // Padding spots share the position of the first point: hidden only
        // when that first point is the leading one.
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

  ExtraLinesData get averageLine => ExtraLinesData(
        horizontalLines: [
          if (average != null)
            HorizontalLine(
              y: average!,
              color: style.accent,
              strokeWidth: 1.5,
              dashArray: const [6, 4],
            ),
        ],
      );
}

/// Y axis: bounds, ticks and the metric used for its labels and unit.
class _Axis {
  final double min;
  final double max;
  final double interval;
  final ChartMetric metric;

  /// Labels in the color of their series when there are two axes, so that
  /// each series is read on the right axis.
  final Color labelColor;

  /// Name displayed above the axis: chosen by the user, or automatic.
  final String name;

  const _Axis({
    required this.min,
    required this.max,
    required this.interval,
    required this.metric,
    required this.labelColor,
    required this.name,
  });
}

String _axisName(String? custom, ChartMetric metric) {
  final name = custom?.trim();
  return name == null || name.isEmpty ? metric.axisName : name;
}

class _Axes {
  final _Axis left;

  /// Axis of the series with a separate scale (null: single axis).
  final _Axis? right;

  const _Axes({required this.left, this.right});

  /// The editor never sets [ChartSeries.separateScale] on the first series
  /// (see `chart_editor.dart`): it always defines the main axis.
  static bool isOnRight(ChartConfig config, ChartSeries series) =>
      series.separateScale;

  double toChart(ChartSeries series, double y) {
    final axis = right;
    if (axis == null || !series.separateScale) {
      return y;
    }
    return left.min +
        (y - axis.min) / (axis.max - axis.min) * (left.max - left.min);
  }

  /// Value of the right axis at the chart coordinate [y].
  double toRight(double y) {
    final axis = right!;
    return axis.min +
        (y - left.min) / (left.max - left.min) * (axis.max - axis.min);
  }

  static _Axes compute({
    required ChartConfig config,
    required List<SeriesData> seriesData,
    required List<Trend?> trends,
    required double? average,
    required ChartStyle style,
  }) {
    Iterable<double> valuesOf(bool right) sync* {
      for (var i = 0; i < seriesData.length; i++) {
        final series = seriesData[i];
        if (isOnRight(config, series.series) != right) {
          continue;
        }
        yield* series.points.map((point) => point.y);
        final trend = trends[i];
        if (trend != null && !series.isEmpty) {
          final xs = series.visiblePoints.map((point) => point.x);
          yield trend.valueAt(xs.reduce(min));
          yield trend.valueAt(xs.reduce(max));
        }
      }
    }

    bool zeroBased(bool right) =>
        config.yFromZero ||
        config.series.any(
          (series) =>
              series.kind == ChartKind.bar &&
              isOnRight(config, series) == right,
        );

    final leftSeries = config.series.first;
    final rightSeries =
        config.series.where((series) => isOnRight(config, series)).firstOrNull;
    final hasRight = rightSeries != null && valuesOf(true).isNotEmpty;

    final leftValues = [...valuesOf(false), if (average != null) average];
    final leftBounds = _bounds(
      leftValues.isEmpty ? [0] : leftValues,
      zeroBased: zeroBased(false),
      isInteger: leftSeries.metric.isInteger,
      minRange: leftSeries.metric.minAxisRange,
    );
    final left = _Axis(
      min: leftBounds.min,
      max: leftBounds.max,
      interval: leftBounds.interval,
      metric: leftSeries.metric,
      labelColor:
          hasRight ? style.seriesColor(leftSeries.colorIndex) : style.labels,
      name: _axisName(config.leftAxisName, leftSeries.metric),
    );
    if (!hasRight) {
      return _Axes(left: left);
    }

    final rightBounds = _alignedBounds(
      valuesOf(true).toList(),
      ticks: ((left.max - left.min) / left.interval).round(),
      zeroBased: zeroBased(true),
      isInteger: rightSeries.metric.isInteger,
    );
    return _Axes(
      left: left,
      right: _Axis(
        min: rightBounds.min,
        max: rightBounds.max,
        interval: rightBounds.interval,
        metric: rightSeries.metric,
        labelColor: style.seriesColor(rightSeries.colorIndex),
        name: _axisName(config.rightAxisName, rightSeries.metric),
      ),
    );
  }

  /// Bounds of an axis, with integer steps for counts.
  static ({double min, double max, double interval}) _bounds(
    List<double> values, {
    required bool zeroBased,
    required bool isInteger,
    required double minRange,
  }) {
    if (zeroBased) {
      final maxValue = max(values.fold<double>(0, max), isInteger ? 1.0 : 0.1);
      var interval = niceInterval(maxValue);
      if (isInteger) {
        interval = max(1, interval.roundToDouble());
      }
      final upper = max(1, ((maxValue * 1.1) / interval).ceil()) * interval;
      return (min: 0, max: upper, interval: interval);
    }
    final bounds = paddedBounds(values, minRange: minRange);
    if (!isInteger || bounds.interval >= 1) {
      return bounds;
    }
    return (
      min: bounds.min.floorToDouble(),
      max: max(bounds.max.ceilToDouble(), bounds.min.floorToDouble() + 1),
      interval: 1,
    );
  }

  /// Bounds of the right axis with exactly [ticks] steps, so that its
  /// labels fall on the grid lines of the main axis.
  static ({double min, double max, double interval}) _alignedBounds(
    List<double> values, {
    required int ticks,
    required bool zeroBased,
    required bool isInteger,
  }) {
    final steps = max(1, ticks);
    final dataMin = values.reduce(min);
    final dataMax = values.reduce(max);
    final lower = zeroBased ? 0.0 : dataMin;
    final range = max(dataMax - lower, isInteger ? 1.0 : 0.1);
    // Some room above the highest value.
    final top = dataMax + range * 0.1;
    var interval = niceInterval(range * 1.1, targetTicks: steps);
    if (isInteger) {
      interval = max(1, interval.roundToDouble());
    }
    for (var attempt = 0; attempt < 20; attempt++) {
      final start = zeroBased ? 0.0 : (dataMin / interval).floor() * interval;
      if (start + interval * steps >= top) {
        return (min: start, max: start + interval * steps, interval: interval);
      }
      interval = _nextNice(interval);
    }
    return (min: lower, max: lower + interval * steps, interval: interval);
  }

  /// Next value of the 1, 2, 5 × 10ⁿ sequence.
  static double _nextNice(double value) {
    final magnitude = pow(10, (log(value) / ln10).floor()).toDouble();
    final normalized = value / magnitude;
    if (normalized < 2 - 1e-9) {
      return 2 * magnitude;
    }
    if (normalized < 5 - 1e-9) {
      return 5 * magnitude;
    }
    return 10 * magnitude;
  }

  SideTitles leftTitles(BuildContext context, ChartStyle style) =>
      _sideTitles(context, style, axis: left, valueAt: (value) => value);

  /// Right axis labels, or the empty strip where the edge dots overflow.
  AxisTitles rightTitles(BuildContext context, ChartStyle style) {
    if (right == null) {
      return chartRightTitles;
    }
    return AxisTitles(
      sideTitles: _sideTitles(
        context,
        style,
        axis: right!,
        valueAt: toRight,
      ),
    );
  }

  SideTitles _sideTitles(
    BuildContext context,
    ChartStyle style, {
    required _Axis axis,
    required double Function(double value) valueAt,
  }) {
    final labelStyle = style.labelStyle.copyWith(color: axis.labelColor);
    return SideTitles(
      showTitles: true,
      // Ticks of the main axis: the right labels fall on the same lines.
      interval: left.interval,
      reservedSize: yAxisReservedSize(
        context,
        min: axis.min,
        max: axis.max,
        interval: axis.interval,
        format: axis.metric.formatAxis,
        style: labelStyle,
      ),
      getTitlesWidget: (value, meta) => SideTitleWidget(
        meta: meta,
        child: Text(axis.metric.formatAxis(valueAt(value)), style: labelStyle),
      ),
    );
  }
}

/// Names of the axes, once above each of them. Each one takes at most half
/// of the width (with "…" when too long).
class _AxisNames extends StatelessWidget {
  final _Axes axes;
  final ChartStyle style;

  /// Title of the chart: an axis name identical to it is not repeated.
  final String title;

  const _AxisNames({
    required this.axes,
    required this.style,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final right = axes.right;
    final showLeft = right != null ||
        axes.left.name.toLowerCase() != title.trim().toLowerCase();
    if (!showLeft && right == null) {
      return const SizedBox.shrink();
    }
    Widget name(_Axis axis, TextAlign align) => Expanded(
          child: Text(
            axis.name,
            textAlign: align,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: style.labelStyle.copyWith(color: axis.labelColor),
          ),
        );

    return Row(
      spacing: 8,
      children: [
        if (showLeft) name(axes.left, TextAlign.left) else const Spacer(),
        if (right != null) name(right, TextAlign.right) else const Spacer(),
      ],
    );
  }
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

const _bottomReservedSize = 32.0;

Widget _noTitle(double value, TitleMeta meta) => const SizedBox.shrink();

/// Line chart on a continuous time axis (no bars).
class _TimeChart extends StatelessWidget {
  final _ChartData data;
  final DateTime? from;
  final DateTime? to;

  const _TimeChart({required this.data, required this.from, required this.to});

  @override
  Widget build(BuildContext context) {
    final style = data.style;
    final seriesData = data.seriesData;
    final nonEmpty = seriesData.where((series) => !series.isEmpty).toList();
    final axes = data.axes;
    // No horizontal margin: the axis goes from the period start (or the
    // first point for "all") to today (or the last point for "all"). No
    // clipping either, so that the edge dots stay whole: they overflow into
    // the strip reserved on the right.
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
    final areaSeries = data.config.series.indexWhere(
      (series) => series.style == SeriesStyle.main,
    );
    final lineBars = [
      for (var i = 0; i < seriesData.length; i++)
        data.lineBar(seriesData[i], showArea: i == areaSeries),
      // After the series: their indexes are >= seriesData.length, which is
      // how the touch callbacks ignore them.
      ...data.trendBars(),
    ];

    return LineChart(
      LineChartData(
        minX: minX,
        maxX: maxX,
        minY: axes.left.min,
        maxY: axes.left.max,
        gridData: style.gridData(yInterval: axes.left.interval),
        borderData: style.borderData,
        extraLinesData: data.averageLine,
        lineBarsData: lineBars,
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(),
          rightTitles: axes.rightTitles(context, style),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: 1,
              reservedSize: _bottomReservedSize,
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
          leftTitles: AxisTitles(sideTitles: axes.leftTitles(context, style)),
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
            final series = seriesData[barIndex];
            return indexes
                .map(
                  (index) =>
                      series.hasLeadingPoint && data.isHiddenSpot(series, index)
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

  /// A single bubble: date of the first touched point, then the real value
  /// of each touched series.
  List<LineTooltipItem?> _tooltipItems(
    BuildContext context,
    List<LineBarSpot> touchedSpots,
  ) {
    final seriesData = data.seriesData;
    final visible = touchedSpots
        .where(
          (spot) =>
              spot.barIndex < seriesData.length &&
              !(seriesData[spot.barIndex].hasLeadingPoint &&
                  data.isHiddenSpot(
                    seriesData[spot.barIndex],
                    spot.spotIndex,
                  )),
        )
        .toList();
    if (visible.isEmpty) {
      return List.filled(touchedSpots.length, null);
    }
    final first = seriesData[visible.first.barIndex];
    final header = _pointLabel(
      context,
      first.series,
      first.points[data.pointIndex(first, visible.first.spotIndex)].date,
    );
    final showLabels = seriesData.length > 1;
    final style = data.style;

    final lines = [
      for (final spot in visible)
        () {
          final series = seriesData[spot.barIndex];
          final value =
              series.points[data.pointIndex(series, spot.spotIndex)].y;
          return [
            if (showLabels) '${series.series.displayLabel} : ',
            series.series.metric.format(value),
          ].join();
        }(),
    ];
    final item = LineTooltipItem(
      '$header\n',
      _tooltipStyle(style),
      children: [
        for (var i = 0; i < lines.length; i++)
          TextSpan(
            text: '${lines[i]}${i < lines.length - 1 ? '\n' : ''}',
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

/// Chart with bars: one slot per month; the line series and the trends are
/// drawn by a transparent line chart on top (fl_chart cannot draw lines on
/// a bar chart), with the same plot area and an X scale where month `key`
/// is the center of its slot (slots are evenly spread with `spaceAround`).
class _SlotsChart extends StatelessWidget {
  final _ChartData data;
  final double width;

  const _SlotsChart({required this.data, required this.width});

  @override
  Widget build(BuildContext context) {
    final style = data.style;
    final axes = data.axes;
    final seriesData = data.seriesData;
    final barSeries = [
      for (final series in seriesData)
        if (series.series.kind == ChartKind.bar) series,
    ];
    final lineSeries = [
      for (final series in seriesData)
        if (series.series.kind == ChartKind.line) series,
    ];

    // Every month of the range gets a slot, even without value, so that the
    // bars and the month labels stay evenly spaced.
    final keys = [
      for (final series in seriesData)
        for (final point in series.visiblePoints) point.x.round(),
    ];
    final months = [
      for (var key = keys.reduce(min); key <= keys.reduce(max); key++) key,
    ];
    ChartPoint? pointAt(SeriesData series, int month) => series.visiblePoints
        .where((point) => point.x.round() == month)
        .firstOrNull;

    final step = monthLabelStep(months.length.toDouble() - 1);
    final firstLabel = months.firstWhere(
      (key) => isLabelledMonth(key, step),
      orElse: () => months.first,
    );
    final leftTitles = axes.leftTitles(context, style);
    final rightTitles = axes.rightTitles(context, style);
    final slot = (width -
            leftTitles.reservedSize -
            rightTitles.sideTitles.reservedSize) /
        months.length;
    final rodWidth = (slot * 0.65 / max(1, barSeries.length)).clamp(2.0, 22.0);

    final barChart = BarChart(
      BarChartData(
        minY: axes.left.min,
        maxY: axes.left.max,
        alignment: BarChartAlignment.spaceAround,
        gridData: style.gridData(yInterval: axes.left.interval),
        borderData: style.borderData,
        extraLinesData: data.averageLine,
        barGroups: [
          for (final month in months)
            BarChartGroupData(
              x: month,
              barsSpace: 2,
              barRods: [
                for (final series in barSeries)
                  BarChartRodData(
                    toY: data.chartY(
                      series.series,
                      pointAt(series, month)?.y ?? 0,
                    ),
                    width: rodWidth,
                    color: series.series.style == SeriesStyle.light
                        ? data.colorOf(series.series).withValues(alpha: 0.45)
                        : data.colorOf(series.series),
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(min(4, rodWidth / 2)),
                    ),
                  ),
              ],
            ),
        ],
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(),
          rightTitles: rightTitles,
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: _bottomReservedSize,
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
            // The month, then the real value of every monthly series (bars
            // and lines) for that month.
            getTooltipItem: (group, groupIndex, rod, rodIndex) {
              final showLabels = seriesData.length > 1;
              final lines = [
                for (final series in seriesData)
                  if (series.series.aggregation.isMonthly)
                    if (pointAt(series, group.x) case final point?)
                      [
                        if (showLabels) '${series.series.displayLabel} : ',
                        series.series.metric.format(point.y),
                      ].join(),
              ];
              return BarTooltipItem(
                '${monthYearLabel(context, dateFromMonthKey(group.x))}\n',
                _tooltipStyle(style),
                children: [
                  for (var i = 0; i < lines.length; i++)
                    TextSpan(
                      text: '${lines[i]}${i < lines.length - 1 ? '\n' : ''}',
                      style: _tooltipStyle(style, bold: i == 0),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );

    final overlayBars = [
      // No area below the lines: it would hide the bars.
      for (final series in lineSeries) data.lineBar(series, showArea: false),
      ...data.trendBars(),
    ];
    if (overlayBars.isEmpty) {
      return barChart;
    }

    return Stack(
      children: [
        barChart,
        IgnorePointer(
          child: LineChart(
            LineChartData(
              minX: months.first - 0.5,
              maxX: months.last + 0.5,
              minY: axes.left.min,
              maxY: axes.left.max,
              gridData: const FlGridData(show: false),
              borderData: FlBorderData(show: false),
              lineTouchData: const LineTouchData(enabled: false),
              lineBarsData: overlayBars,
              titlesData: FlTitlesData(
                topTitles: const AxisTitles(),
                rightTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: rightTitles.sideTitles.reservedSize,
                    getTitlesWidget: _noTitle,
                  ),
                ),
                bottomTitles: const AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: _bottomReservedSize,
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

class _Legend extends StatelessWidget {
  final _ChartData data;

  const _Legend({required this.data});

  @override
  Widget build(BuildContext context) {
    final config = data.config;
    final style = data.style;
    final trends = data.trends;
    final average = data.average;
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
              color: series.style == SeriesStyle.light
                  ? data.colorOf(series).withValues(alpha: 0.45)
                  : data.colorOf(series),
              label: series.displayLabel,
            ),
        for (var i = 0; i < config.series.length; i++)
          if (trends[i] != null)
            ChartLegendItem(
              color: data.colorOf(config.series[i]),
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
                '${config.series.first.metric.format(average, precise: true)}',
          ),
      ],
    );
  }
}

/// Slope with its sign, e.g. "+0,03 L/100km".
String _signed(ChartMetric metric, double value) =>
    '${value > 0 ? '+' : ''}${metric.format(value, precise: true)}';
