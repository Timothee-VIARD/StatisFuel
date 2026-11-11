import 'dart:math';

import 'package:statisfuel/collections/collections.dart';

import 'chart_config.dart';
import 'chart_helpers.dart';

/// Points computed from the fill-ups for one [ChartSeries].

class ChartPoint {
  /// Month based position (see [monthPositionOf]); for bar charts, the month
  /// key itself.
  final double x;
  final double y;

  /// Fill-up date, or first day of the month for monthly series.
  final DateTime date;

  const ChartPoint({required this.x, required this.y, required this.date});
}

class SeriesData {
  final ChartSeries series;
  final List<ChartPoint> points;

  /// The first point comes from the last fill-up before the period, moved
  /// exactly to the period start: it only extends the line to the left
  /// border (no dot, no tooltip).
  final bool hasLeadingPoint;

  const SeriesData({
    required this.series,
    required this.points,
    this.hasLeadingPoint = false,
  });

  /// Points inside the period.
  Iterable<ChartPoint> get visiblePoints =>
      hasLeadingPoint ? points.skip(1) : points;

  bool get isEmpty => visiblePoints.isEmpty;
}

/// Computes [series] from [data], between [from] (null: everything) and
/// [to] (null: the last fill-up).
///
/// [monthSlots]: the X axis is made of month slots (charts with bars) where
/// month `key` is centred on `x = key`; otherwise it is a continuous time
/// axis (see [monthPositionOf]).
SeriesData computeSeries(
  ChartSeries series,
  List<Consumption> data, {
  required bool monthSlots,
  DateTime? from,
  DateTime? to,
}) {
  if (series.aggregation.isMonthly) {
    return _monthly(series, data, monthSlots: monthSlots, from: from, to: to);
  }
  if (!monthSlots) {
    return _perFillUp(series, data, from: from);
  }
  // Month slots start at the 1st day of the first month, and month `key`
  // spans [key - 0.5, key + 0.5].
  final result = _perFillUp(
    series,
    data,
    from: from != null ? DateTime(from.year, from.month) : null,
  );
  return SeriesData(
    series: series,
    hasLeadingPoint: result.hasLeadingPoint,
    points: [
      for (final point in result.points)
        ChartPoint(x: point.x - 0.5, y: point.y, date: point.date),
    ],
  );
}

SeriesData _perFillUp(
  ChartSeries series,
  List<Consumption> data, {
  DateTime? from,
}) {
  final metric = series.metric;
  final sorted = data.where((c) => metric.valueOf(c) != null).toList()
    ..sort((a, b) => a.date.compareTo(b.date));
  final window = max(1, series.movingAverage ?? 1);

  final points = <ChartPoint>[];
  var hasLeadingPoint = false;
  for (var i = 0; i < sorted.length; i++) {
    final consumption = sorted[i];
    if (from != null && consumption.date.isBefore(from)) {
      // Only the last fill-up before the period is kept, to extend the line.
      final isLastBefore =
          i + 1 < sorted.length && !sorted[i + 1].date.isBefore(from);
      if (!isLastBefore) {
        continue;
      }
      hasLeadingPoint = true;
    }
    // The moving average also uses the fill-ups before the period, so that
    // it starts accurately.
    final values = sorted
        .sublist(max(0, i - window + 1), i + 1)
        .map((c) => metric.valueOf(c)!);
    points.add(
      ChartPoint(
        x: monthPositionOf(consumption.date),
        y: values.reduce((a, b) => a + b) / values.length,
        date: consumption.date,
      ),
    );
  }

  if (hasLeadingPoint && points.length >= 2) {
    // Moved exactly to the period start, linearly interpolated with the next
    // fill-up: the line reaches the left border without any clipping.
    final a = points[0];
    final b = points[1];
    final startX = monthPositionOf(from!);
    final ratio = b.x == a.x ? 1.0 : (startX - a.x) / (b.x - a.x);
    points[0] = ChartPoint(x: startX, y: a.y + (b.y - a.y) * ratio, date: from);
  } else if (hasLeadingPoint) {
    points.clear();
    hasLeadingPoint = false;
  }

  return SeriesData(
    series: series,
    points: points,
    hasLeadingPoint: hasLeadingPoint,
  );
}

SeriesData _monthly(
  ChartSeries series,
  List<Consumption> data, {
  required bool monthSlots,
  DateTime? from,
  DateTime? to,
}) {
  // Months are always complete: the first month counts from its 1st day.
  final start = from != null ? DateTime(from.year, from.month) : null;
  final valuesByMonth = <int, List<double>>{};
  for (final consumption in data) {
    final value = series.metric.valueOf(consumption);
    if (value == null || (start != null && consumption.date.isBefore(start))) {
      continue;
    }
    valuesByMonth
        .putIfAbsent(monthKeyOf(consumption.date), () => [])
        .add(value);
  }
  if (valuesByMonth.isEmpty) {
    return SeriesData(series: series, points: const []);
  }

  final firstMonth =
      start != null ? monthKeyOf(start) : valuesByMonth.keys.reduce(min);
  final lastMonth = max(
    valuesByMonth.keys.reduce(max),
    to != null ? monthKeyOf(to) : 0,
  );
  final isSum = series.aggregation == ChartAggregation.monthlySum;

  final points = <ChartPoint>[];
  for (var key = firstMonth; key <= lastMonth; key++) {
    final values = valuesByMonth[key];
    final double y;
    if (values == null) {
      // A month without fill-up spends nothing, but has no average.
      if (!isSum) {
        continue;
      }
      y = 0;
    } else {
      final total = values.reduce((a, b) => a + b);
      y = isSum ? total : total / values.length;
    }
    points.add(
      ChartPoint(
        // On a time axis, the monthly value is in the middle of the month.
        x: monthSlots ? key.toDouble() : key + 0.5,
        y: y,
        date: dateFromMonthKey(key),
      ),
    );
  }
  return SeriesData(series: series, points: points);
}

/// Least squares line `y = intercept + slope * x`.
class Trend {
  final double slope;
  final double intercept;

  const Trend({required this.slope, required this.intercept});

  double valueAt(double x) => intercept + slope * x;
}

/// Linear regression of [points] (x given by [xOf]); null with fewer than
/// two distinct X values.
Trend? linearTrend<P>(
  Iterable<P> points, {
  required double Function(P point) xOf,
  required double Function(P point) yOf,
}) {
  final list = points.toList();
  final n = list.length;
  if (n < 2) {
    return null;
  }
  final meanX = list.map(xOf).reduce((a, b) => a + b) / n;
  final meanY = list.map(yOf).reduce((a, b) => a + b) / n;
  var covariance = 0.0;
  var variance = 0.0;
  for (final point in list) {
    final dx = xOf(point) - meanX;
    covariance += dx * (yOf(point) - meanY);
    variance += dx * dx;
  }
  if (variance == 0) {
    return null;
  }
  final slope = covariance / variance;
  return Trend(slope: slope, intercept: meanY - slope * meanX);
}
