import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/widget.dart';
import 'package:statisfuel/i18n/strings.g.dart';

import 'chart_helpers.dart';

/// Total spent per month, as bars starting at 0 €.
class MonthlyExpensesChart extends StatelessWidget {
  final List<Consumption> data;

  /// Start of the period (null: everything). Months are always complete:
  /// the month containing this date is counted from its 1st day.
  final DateTime? from;

  /// End of the displayed range (null: the last fill-up).
  final DateTime? to;

  const MonthlyExpensesChart({
    super.key,
    required this.data,
    this.from,
    this.to,
  });

  /// Totals per month key, months without fill-up included (0 €).
  Map<int, double> _totalsByMonth() {
    final totals = <int, double>{};
    final start = from != null ? DateTime(from!.year, from!.month) : null;
    for (final consumption in data) {
      final price = consumption.totalPrice;
      if (price == null || !price.isFinite || price < 0) {
        continue;
      }
      if (start != null && consumption.date.isBefore(start)) {
        continue;
      }
      totals.update(
        monthKeyOf(consumption.date),
        (total) => total + price,
        ifAbsent: () => price,
      );
    }
    if (totals.isEmpty) {
      return totals;
    }

    final firstMonth =
        start != null ? monthKeyOf(start) : totals.keys.reduce(min);
    final lastMonth = max(
      totals.keys.reduce(max),
      to != null ? monthKeyOf(to!) : 0,
    );
    return {
      for (var key = firstMonth; key <= lastMonth; key++) key: totals[key] ?? 0,
    };
  }

  @override
  Widget build(BuildContext context) {
    final style = ChartStyle.of(context);
    final totals = _totalsByMonth();
    final average = totals.isEmpty
        ? 0.0
        : totals.values.reduce((a, b) => a + b) / totals.length;
    final averageColor = style.accent;

    return TVCard(
      title: (_) => t.statistics.expensesChart.title,
      content: totals.isEmpty
          ? const ChartEmptyMessage()
          : Column(
              spacing: 12,
              children: [
                AspectRatio(
                  aspectRatio: 1.6,
                  child: LayoutBuilder(
                    builder: (context, constraints) => _buildChart(
                      context,
                      style,
                      totals: totals,
                      average: average,
                      averageColor: averageColor,
                      width: constraints.maxWidth,
                    ),
                  ),
                ),
                ChartLegendItem(
                  color: averageColor,
                  dashed: true,
                  label: '${t.statistics.average} : '
                      '${currencyFormat.format(average)}',
                ),
              ],
            ),
    );
  }

  Widget _buildChart(
    BuildContext context,
    ChartStyle style, {
    required Map<int, double> totals,
    required double average,
    required Color averageColor,
    required double width,
  }) {
    final months = totals.keys.toList();
    final maxValue = totals.values.reduce(max);
    final yInterval = niceInterval(max(maxValue, 1));
    final maxY = max(1, ((maxValue * 1.1) / yInterval).ceil()) * yInterval;
    final step = monthLabelStep(months.length.toDouble() - 1);
    final firstLabel = months.firstWhere(
      (key) => isLabelledMonth(key, step),
      orElse: () => months.first,
    );
    final leftReservedSize = yAxisReservedSize(
      context,
      min: 0,
      max: maxY,
      interval: yInterval,
      format: currencyAxisFormat.format,
      style: style.labelStyle,
    );
    final barWidth =
        ((width - leftReservedSize - chartSideMargin) / months.length * 0.65)
            .clamp(2.0, 22.0);

    return BarChart(
      BarChartData(
        minY: 0,
        maxY: maxY,
        alignment: BarChartAlignment.spaceAround,
        gridData: style.gridData(yInterval: yInterval),
        borderData: style.borderData,
        extraLinesData: ExtraLinesData(
          horizontalLines: [
            HorizontalLine(
              y: average,
              color: averageColor,
              strokeWidth: 1.5,
              dashArray: const [6, 4],
            ),
          ],
        ),
        barGroups: [
          for (final key in months)
            BarChartGroupData(
              x: key,
              barRods: [
                BarChartRodData(
                  toY: totals[key]!,
                  width: barWidth,
                  color: style.primary,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(min(4, barWidth / 2)),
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
                final isLabelled =
                    months.length <= 2 ? true : isLabelledMonth(key, step);
                if (!isLabelled) {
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
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: yInterval,
              reservedSize: leftReservedSize,
              getTitlesWidget: (value, meta) => SideTitleWidget(
                meta: meta,
                child: Text(
                  currencyAxisFormat.format(value),
                  style: style.labelStyle,
                ),
              ),
            ),
          ),
        ),
        barTouchData: BarTouchData(
          touchTooltipData: BarTouchTooltipData(
            fitInsideHorizontally: true,
            fitInsideVertically: true,
            maxContentWidth: 180,
            tooltipBorderRadius: BorderRadius.circular(8),
            tooltipPadding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            getTooltipColor: (_) => style.tooltipBackground,
            getTooltipItem: (group, groupIndex, rod, rodIndex) =>
                BarTooltipItem(
              '${monthYearLabel(context, dateFromMonthKey(group.x))}\n',
              TextStyle(color: style.tooltipText, fontSize: 12),
              children: [
                TextSpan(
                  text: currencyFormat.format(rod.toY),
                  style: TextStyle(
                    color: style.tooltipText,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
