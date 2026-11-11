import 'package:statisfuel/i18n/strings.g.dart';

import 'chart_config.dart';

/// Charts saved on the first launch of the statistics page (and when the user
/// restores the default charts). They are then ordinary saved charts: the
/// user can edit or delete them. Adding a default chart is just a new
/// [ChartConfig] in this list.
List<ChartConfig> defaultCharts() => [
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
    ];
