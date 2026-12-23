import 'package:statisfuel/i18n/strings.g.dart';

import 'chart_config.dart';

/// Charts saved on the first launch of the statistics page (and when the user
/// restores the default charts). They are then ordinary saved charts: the
/// user can edit or delete them. Adding a default chart is just a new
/// [ChartConfig] in this list.
List<ChartConfig> defaultCharts([Translations? translations]) {
  final t = translations ?? LocaleSettings.currentLocale.translations;
  return [
    // Consumption of each fill-up (discreet dots) and its moving average.
    ChartConfig(
      id: 'default_consumption',
      title: t.statistics.consumptionChart.title,
      series: [
        ChartSeries(
          metric: ChartMetric.litersPer100km,
          style: SeriesStyle.light,
          label: t.statistics.consumptionChart.fillUp,
        ),
        ChartSeries(
          metric: ChartMetric.litersPer100km,
          movingAverage: 5,
          label: t.statistics.consumptionChart.movingAverage(count: 5),
        ),
      ],
    ),
    // Total spent per month, with the average month.
    ChartConfig(
      id: 'default_expenses',
      title: t.statistics.expensesChart.title,
      series: const [
        ChartSeries(
          metric: ChartMetric.totalPrice,
          aggregation: ChartAggregation.monthlySum,
          kind: ChartKind.bar,
        ),
      ],
      showAverageLine: true,
    ),
    // Price per liter of each fill-up, with the average of the period.
    ChartConfig(
      id: 'default_price_per_liter',
      title: t.statistics.pricePerLiterChart.title,
      series: const [ChartSeries(metric: ChartMetric.pricePerLiter)],
      showAverageLine: true,
    ),
    // Cost per km of each fill-up (discreet dots) and its moving average.
    ChartConfig(
      id: 'default_cost_per_km',
      title: t.statistics.costPerKmChart.title,
      series: [
        ChartSeries(
          metric: ChartMetric.costPerKm,
          style: SeriesStyle.light,
          label: t.statistics.consumptionChart.fillUp,
        ),
        ChartSeries(
          metric: ChartMetric.costPerKm,
          movingAverage: 5,
          label: t.statistics.consumptionChart.movingAverage(count: 5),
        ),
      ],
    ),
  ];
}

/// [chart] with its default texts, saved in another language, in the current
/// one. The texts written by the user are kept.
ChartConfig localizeDefaultTexts(ChartConfig chart) {
  if (!chart.id.startsWith('default_')) {
    return chart;
  }
  final current =
      defaultCharts().where((item) => item.id == chart.id).firstOrNull;
  if (current == null) {
    return chart;
  }
  // Every default text of this chart, in every language.
  final translated = <String, String>{};
  for (final locale in AppLocale.values) {
    final other = defaultCharts(locale.translations)
        .firstWhere((item) => item.id == chart.id);
    translated[other.title] = current.title;
    for (var i = 0; i < other.series.length; i++) {
      final label = other.series[i].label;
      if (label != null) {
        translated[label] = current.series[i].label!;
      }
    }
  }
  return chart.copyWith(
    title: translated[chart.title],
    series: [
      for (final series in chart.series)
        series.withLabel(translated[series.label] ?? series.label),
    ],
  );
}
