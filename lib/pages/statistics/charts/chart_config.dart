import 'package:flutter/foundation.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/region/app_formats.dart';
import 'package:statisfuel/i18n/strings.g.dart';

/// Description of a statistics chart: everything needed to draw it, and to
/// save it when the user creates one (see [ChartConfig.toJson]).

enum ChartKind {
  line,
  bar;

  String get label => switch (this) {
        ChartKind.line => t.statistics.chart.kind.line,
        ChartKind.bar => t.statistics.chart.kind.bar,
      };
}

/// How the values of the fill-ups are combined.
enum ChartAggregation {
  /// One point per fill-up (line charts only).
  perFillUp,

  /// Sum of the values of each month (months without fill-up count as 0).
  monthlySum,

  /// Average of the values of each month (months without fill-up are gaps).
  monthlyAverage;

  bool get isMonthly => this != ChartAggregation.perFillUp;

  String get label => switch (this) {
        ChartAggregation.perFillUp => t.statistics.chart.aggregations.perFillUp,
        ChartAggregation.monthlySum =>
          t.statistics.chart.aggregations.monthlySum,
        ChartAggregation.monthlyAverage =>
          t.statistics.chart.aggregations.monthlyAverage,
      };
}

/// Value of a fill-up that can be displayed.
enum ChartMetric {
  litersPer100km,
  costPerKm,
  pricePerLiter,
  totalPrice,
  liters,
  distance,
  fillUps;

  String get label => switch (this) {
        ChartMetric.litersPer100km => t.statistics.chart.metrics.litersPer100km,
        ChartMetric.costPerKm => t.statistics.chart.metrics.costPerKm,
        ChartMetric.pricePerLiter => t.statistics.chart.metrics.pricePerLiter,
        ChartMetric.totalPrice => t.statistics.chart.metrics.totalPrice,
        ChartMetric.liters => t.statistics.chart.metrics.liters,
        ChartMetric.distance => t.statistics.chart.metrics.distance,
        ChartMetric.fillUps => t.statistics.chart.metrics.fillUps,
      };

  String get unit => switch (this) {
        ChartMetric.litersPer100km => t.unit.litersPer100km,
        ChartMetric.costPerKm => AppFormats.costPerKm,
        ChartMetric.pricePerLiter => AppFormats.pricePerLiter,
        ChartMetric.totalPrice => AppFormats.price,
        ChartMetric.liters => t.unit.volume,
        ChartMetric.distance => t.unit.distance,
        ChartMetric.fillUps => t.unit.fillUps,
      };

  /// Automatic name of an axis showing this metric, e.g. "Prix du litre
  /// (€/L)". Each unit belongs to a single metric, so it is never ambiguous.
  String get axisName => this == ChartMetric.fillUps ? label : '$label ($unit)';

  /// Value of [consumption] for this metric (null when unknown).
  double? valueOf(Consumption consumption) {
    final value = switch (this) {
      ChartMetric.litersPer100km => consumption.litersPer100km,
      ChartMetric.costPerKm => consumption.costPerKm,
      ChartMetric.pricePerLiter => consumption.pricePerLiter,
      ChartMetric.totalPrice => consumption.totalPrice,
      ChartMetric.liters => consumption.liters,
      ChartMetric.distance => consumption.distance,
      ChartMetric.fillUps => 1.0,
    };
    return value != null && value.isFinite ? value : null;
  }

  /// Aggregations that make sense: a sum of ratios (L/100km, €/km, €/L) is
  /// meaningless, and the number of fill-ups only exists per month.
  List<ChartAggregation> get aggregations => switch (this) {
        ChartMetric.litersPer100km ||
        ChartMetric.costPerKm ||
        ChartMetric.pricePerLiter =>
          const [ChartAggregation.perFillUp, ChartAggregation.monthlyAverage],
        ChartMetric.fillUps => const [ChartAggregation.monthlySum],
        _ => ChartAggregation.values,
      };

  /// The Y axis keeps integer steps (e.g. a number of fill-ups).
  bool get isInteger => this == ChartMetric.fillUps;

  /// Smallest range of values the Y axis zooms on: small enough to show the
  /// variations of the metric, large enough for distinct axis labels (see
  /// [formatAxis]).
  double get minAxisRange => switch (this) {
        ChartMetric.costPerKm => 0.05,
        ChartMetric.pricePerLiter => 0.1,
        _ => 0.5,
      };

  /// Value with its unit, as displayed in the tooltips.
  ///
  /// [precise] keeps more decimals, for averages and slopes (e.g. 1,7
  /// fill-ups per month, +0,004 €/L per month) that are not raw values.
  String format(double value, {bool precise = false}) {
    final pattern = switch (this) {
      ChartMetric.costPerKm => precise ? '0.0000' : '0.000',
      ChartMetric.pricePerLiter when precise => '0.000',
      ChartMetric.distance => precise ? '#,##0.#' : '#,##0',
      ChartMetric.fillUps => precise ? '0.##' : '0',
      ChartMetric.totalPrice => '#,##0.00',
      _ => '0.00',
    };
    return AppFormats.withUnit(AppFormats.number(pattern).format(value), unit);
  }

  /// Value displayed on the Y axis, without unit: the unit is displayed
  /// once above the axis.
  String formatAxis(double value) {
    final pattern = switch (this) {
      ChartMetric.costPerKm || ChartMetric.pricePerLiter => '0.00',
      ChartMetric.litersPer100km => '0.0',
      _ => '#,##0',
    };
    return AppFormats.number(pattern).format(value);
  }
}

enum SeriesStyle {
  /// Thick line with a filled area, or plain bars.
  main,

  /// Thin translucent line with dots: raw values behind a main series.
  light;

  String get label => switch (this) {
        SeriesStyle.main => t.statistics.chart.styles.main,
        SeriesStyle.light => t.statistics.chart.styles.light,
      };
}

/// One data series of a chart.
@immutable
class ChartSeries {
  final ChartMetric metric;
  final ChartAggregation aggregation;

  /// Number of fill-ups of the trailing moving average (per fill-up line
  /// series only), null for the raw values.
  final int? movingAverage;

  final SeriesStyle style;

  /// Index in the chart palette (see `ChartStyle.seriesColor`).
  final int colorIndex;

  /// Name in the legend and the tooltips; generated when null.
  final String? label;

  /// Dashed linear regression line of the visible values.
  final bool showTrend;

  /// Line or bars; bars need a monthly aggregation.
  final ChartKind kind;

  /// Drawn on its own scale, read on the right axis (e.g. a number of
  /// fill-ups next to amounts). The first series always uses the main axis.
  final bool separateScale;

  const ChartSeries({
    required this.metric,
    this.kind = ChartKind.line,
    this.separateScale = false,
    this.aggregation = ChartAggregation.perFillUp,
    this.movingAverage,
    this.style = SeriesStyle.main,
    this.colorIndex = 0,
    this.label,
    this.showTrend = false,
  });

  String get displayLabel {
    if (label != null) {
      return label!;
    }
    final labels = t.statistics.chart.seriesLabel;
    return switch (aggregation) {
      ChartAggregation.perFillUp => movingAverage != null
          ? labels.movingAverage(metric: metric.label, count: movingAverage!)
          : metric.label,
      ChartAggregation.monthlySum => labels.monthlySum(metric: metric.label),
      ChartAggregation.monthlyAverage =>
        labels.monthlyAverage(metric: metric.label),
    };
  }

  ChartSeries copyWith({
    ChartMetric? metric,
    ChartAggregation? aggregation,
    int? Function()? movingAverage,
    SeriesStyle? style,
    int? colorIndex,
    bool? showTrend,
    ChartKind? kind,
    bool? separateScale,
  }) {
    return ChartSeries(
      metric: metric ?? this.metric,
      kind: kind ?? this.kind,
      separateScale: separateScale ?? this.separateScale,
      aggregation: aggregation ?? this.aggregation,
      movingAverage:
          movingAverage != null ? movingAverage() : this.movingAverage,
      style: style ?? this.style,
      colorIndex: colorIndex ?? this.colorIndex,
      label: label,
      showTrend: showTrend ?? this.showTrend,
    );
  }

  ChartSeries withLabel(String? label) => ChartSeries(
        metric: metric,
        kind: kind,
        separateScale: separateScale,
        aggregation: aggregation,
        movingAverage: movingAverage,
        style: style,
        colorIndex: colorIndex,
        label: label,
        showTrend: showTrend,
      );

  Map<String, dynamic> toJson() => {
        'metric': metric.name,
        'kind': kind.name,
        if (separateScale) 'separateScale': true,
        'aggregation': aggregation.name,
        if (movingAverage != null) 'movingAverage': movingAverage,
        'style': style.name,
        'colorIndex': colorIndex,
        if (label != null) 'label': label,
        if (showTrend) 'trend': true,
      };

  /// [defaultKind]: type of the whole chart in the first saved version, when
  /// the type was not chosen per series.
  static ChartSeries? fromJson(
    Map<String, dynamic> json, {
    ChartKind defaultKind = ChartKind.line,
  }) {
    final metric = _byName(ChartMetric.values, json['metric']);
    if (metric == null) {
      return null;
    }
    return ChartSeries(
      metric: metric,
      kind: _byName(ChartKind.values, json['kind']) ?? defaultKind,
      separateScale: json['separateScale'] as bool? ?? false,
      aggregation: _byName(ChartAggregation.values, json['aggregation']) ??
          ChartAggregation.perFillUp,
      movingAverage: json['movingAverage'] as int?,
      style: _byName(SeriesStyle.values, json['style']) ?? SeriesStyle.main,
      colorIndex: json['colorIndex'] as int? ?? 0,
      label: json['label'] as String?,
      showTrend: json['trend'] as bool? ?? false,
    );
  }
}

/// A complete chart: built in (see `builtin_charts.dart`) or created by the
/// user in the chart editor.
@immutable
class ChartConfig {
  final String id;
  final String title;
  final List<ChartSeries> series;

  /// Dashed horizontal line at the average of the first series.
  final bool showAverageLine;

  /// The Y axis starts at 0 (always the case for an axis with bars).
  final bool yFromZero;

  /// Names chosen by the user for the axes; null: automatic name (see
  /// [ChartMetric.axisName]).
  final String? leftAxisName;
  final String? rightAxisName;

  const ChartConfig({
    required this.id,
    required this.title,
    required this.series,
    this.showAverageLine = false,
    this.yFromZero = false,
    this.leftAxisName,
    this.rightAxisName,
  });

  /// With bars, the X axis is made of month slots; otherwise it is a
  /// continuous time axis.
  bool get hasBars => series.any((item) => item.kind == ChartKind.bar);

  /// True when some series is drawn on the right axis.
  bool get hasSeparateScale => series.skip(1).any((item) => item.separateScale);

  ChartConfig copyWith({
    String? title,
    List<ChartSeries>? series,
    bool? showAverageLine,
    bool? yFromZero,
    String? Function()? leftAxisName,
    String? Function()? rightAxisName,
  }) {
    return ChartConfig(
      id: id,
      title: title ?? this.title,
      series: series ?? this.series,
      showAverageLine: showAverageLine ?? this.showAverageLine,
      yFromZero: yFromZero ?? this.yFromZero,
      leftAxisName: leftAxisName != null ? leftAxisName() : this.leftAxisName,
      rightAxisName:
          rightAxisName != null ? rightAxisName() : this.rightAxisName,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'series': [for (final item in series) item.toJson()],
        'showAverageLine': showAverageLine,
        'yFromZero': yFromZero,
        if (leftAxisName != null) 'leftAxisName': leftAxisName,
        if (rightAxisName != null) 'rightAxisName': rightAxisName,
      };

  /// Null when the saved data is not usable (e.g. unknown metric).
  static ChartConfig? fromJson(Map<String, dynamic> json) {
    // First saved version: one type for the whole chart.
    final legacyKind =
        _byName(ChartKind.values, json['kind']) ?? ChartKind.line;
    final series = [
      for (final item in json['series'] as List? ?? const [])
        if (item is Map<String, dynamic>)
          ChartSeries.fromJson(item, defaultKind: legacyKind),
    ].whereType<ChartSeries>().toList();
    if (series.isEmpty || json['id'] is! String) {
      return null;
    }
    return ChartConfig(
      id: json['id'] as String,
      title: json['title'] as String? ?? '',
      series: series,
      showAverageLine: json['showAverageLine'] as bool? ?? false,
      yFromZero: json['yFromZero'] as bool? ?? false,
      leftAxisName: json['leftAxisName'] as String?,
      rightAxisName: json['rightAxisName'] as String?,
    );
  }
}

T? _byName<T extends Enum>(List<T> values, Object? name) =>
    values.where((value) => value.name == name).firstOrNull;
