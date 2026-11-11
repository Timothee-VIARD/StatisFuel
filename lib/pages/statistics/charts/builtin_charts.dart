import 'package:statisfuel/i18n/strings.g.dart';

import 'chart_config.dart';

/// Charts always displayed on the statistics page. Adding one is just a new
/// [ChartConfig] in this list.
List<ChartConfig> builtinCharts() => [
      // Consumption of each fill-up (discreet dots) and its moving average.
      ChartConfig(
        id: 'builtin_consumption',
        title: t.statistics.consumptionChart.title,
        kind: ChartKind.line,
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
        id: 'builtin_expenses',
        title: t.statistics.expensesChart.title,
        kind: ChartKind.bar,
        series: const [
          ChartSeries(
            metric: ChartMetric.totalPrice,
            aggregation: ChartAggregation.monthlySum,
          ),
        ],
        showAverageLine: true,
      ),
    ];
