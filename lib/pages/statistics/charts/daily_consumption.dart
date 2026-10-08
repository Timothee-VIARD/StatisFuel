import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/widget.dart';
import 'package:statisfuel/i18n/strings.g.dart';

import 'chart_helpers.dart';

/// Consumption (L/100km) of each fill-up, with a trailing moving average to
/// smooth the noise between two fill-ups.
class DailyConsumptionChart extends StatelessWidget {
  /// Number of fill-ups used by the moving average.
  static const int movingAverageWindow = 5;

  final List<Consumption> data;

  /// Only fill-ups after this date are displayed (null: everything). The
  /// moving average still uses the previous fill-ups so it starts accurately.
  final DateTime? from;

  /// End of the displayed range (null: the last fill-up).
  final DateTime? to;

  const DailyConsumptionChart({
    super.key,
    required this.data,
    this.from,
    this.to,
  });

  @override
  Widget build(BuildContext context) {
    final style = ChartStyle.of(context);
    final averageColor = style.primary;
    final rawColor = style.primary.withValues(alpha: 0.45);

    final sorted = data
        .where((c) => c.litersPer100km?.isFinite ?? false)
        .toList()
      ..sort((a, b) => a.date.compareTo(b.date));

    final rawSpots = <FlSpot>[];
    final averageSpots = <FlSpot>[];
    final dates = <DateTime>[];
    // True when the first spot comes from the last fill-up before the period:
    // it only extends the lines to the left border (no dot, no tooltip).
    var hasLeadingSpot = false;
    for (var i = 0; i < sorted.length; i++) {
      final consumption = sorted[i];
      if (from != null && consumption.date.isBefore(from!)) {
        final isLastBefore =
            i + 1 < sorted.length && !sorted[i + 1].date.isBefore(from!);
        if (!isLastBefore) {
          continue;
        }
        hasLeadingSpot = true;
      }
      final window = sorted.sublist(max(0, i - movingAverageWindow + 1), i + 1);
      final average =
          window.map((c) => c.litersPer100km!).reduce((a, b) => a + b) /
              window.length;
      final x = monthPositionOf(consumption.date);
      rawSpots.add(FlSpot(x, consumption.litersPer100km!));
      averageSpots.add(FlSpot(x, average));
      dates.add(consumption.date);
    }

    // The leading fill-up is moved exactly to the period start, its values
    // linearly interpolated with the next fill-up: the lines reach the left
    // border without any clipping (which would also cut the edge dots).
    if (hasLeadingSpot && rawSpots.length >= 2) {
      final startX = monthPositionOf(from!);
      FlSpot interpolate(FlSpot a, FlSpot b) {
        final ratio = b.x == a.x ? 1.0 : (startX - a.x) / (b.x - a.x);
        return FlSpot(startX, a.y + (b.y - a.y) * ratio);
      }

      rawSpots[0] = interpolate(rawSpots[0], rawSpots[1]);
      averageSpots[0] = interpolate(averageSpots[0], averageSpots[1]);
    }

    return TVCard(
      title: (_) => t.statistics.consumptionChart.title,
      content: rawSpots.length <= (hasLeadingSpot ? 1 : 0)
          ? const ChartEmptyMessage()
          : Column(
              spacing: 12,
              children: [
                AspectRatio(
                  aspectRatio: 1.6,
                  child: _buildChart(
                    context,
                    style,
                    rawSpots: rawSpots,
                    averageSpots: averageSpots,
                    dates: dates,
                    hasLeadingSpot: hasLeadingSpot,
                    rawColor: rawColor,
                    averageColor: averageColor,
                  ),
                ),
                Wrap(
                  spacing: 16,
                  runSpacing: 4,
                  alignment: WrapAlignment.center,
                  children: [
                    ChartLegendItem(
                      color: rawColor,
                      label: t.statistics.consumptionChart.fillUp,
                    ),
                    ChartLegendItem(
                      color: averageColor,
                      label: t.statistics.consumptionChart
                          .movingAverage(count: movingAverageWindow),
                    ),
                  ],
                ),
              ],
            ),
    );
  }

  Widget _buildChart(
    BuildContext context,
    ChartStyle style, {
    required List<FlSpot> rawSpots,
    required List<FlSpot> averageSpots,
    required List<DateTime> dates,
    required bool hasLeadingSpot,
    required Color rawColor,
    required Color averageColor,
  }) {
    final bounds = paddedBounds(rawSpots.map((spot) => spot.y));
    // No horizontal margin: the axis goes from the period start (or the
    // first fill-up for "all") to today (or the last fill-up for "all").
    // No clipping either, so that the edge dots stay whole (fl_chart clips
    // every side at the plot border as soon as one side is clipped).
    final minX = from != null ? monthPositionOf(from!) : rawSpots.first.x;
    final maxX = max(
      max(rawSpots.last.x, to != null ? monthPositionOf(to!) : 0.0),
      minX + 0.5,
    );
    final step = monthLabelStep(maxX - minX);
    final leftReservedSize = yAxisReservedSize(
      context,
      min: bounds.min,
      max: bounds.max,
      interval: bounds.interval,
      format: consumptionAxisFormat.format,
      style: style.labelStyle,
    );
    final firstLabel = (minX.ceil() / step).ceil() * step;

    return LineChart(
      LineChartData(
        minX: minX,
        maxX: maxX,
        minY: bounds.min,
        maxY: bounds.max,
        gridData: style.gridData(yInterval: bounds.interval),
        borderData: style.borderData,
        lineBarsData: [
          LineChartBarData(
            spots: rawSpots,
            barWidth: 1,
            color: rawColor.withValues(alpha: 0.25),
            dotData: FlDotData(
              checkToShowDot: (spot, bar) =>
                  !hasLeadingSpot || spot != bar.spots.first,
              getDotPainter: (spot, percent, bar, index) => FlDotCirclePainter(
                radius: 2.5,
                color: rawColor,
              ),
            ),
          ),
          LineChartBarData(
            spots: averageSpots,
            // Not curved: with fill-ups very close to each other followed
            // by a long gap, the Bézier curve loops backwards.
            barWidth: 3,
            isStrokeJoinRound: true,
            isStrokeCapRound: true,
            color: averageColor,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                colors: [
                  averageColor.withValues(alpha: 0.25),
                  averageColor.withValues(alpha: 0.02),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ],
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(),
          // Empty strip outside the plot area: the axis still ends exactly
          // at today, but the last dot can overflow into it.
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
            sideTitles: SideTitles(
              showTitles: true,
              interval: bounds.interval,
              reservedSize: leftReservedSize,
              getTitlesWidget: (value, meta) => SideTitleWidget(
                meta: meta,
                child: Text(
                  consumptionAxisFormat.format(value),
                  style: style.labelStyle,
                ),
              ),
            ),
          ),
        ),
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            fitInsideHorizontally: true,
            fitInsideVertically: true,
            maxContentWidth: 180,
            tooltipBorderRadius: BorderRadius.circular(8),
            tooltipPadding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            getTooltipColor: (_) => style.tooltipBackground,
            // Both series share the same X values: everything is shown in a
            // single item (date, fill-up value, moving average).
            getTooltipItems: (touchedSpots) {
              var shown = false;
              return touchedSpots.map((spot) {
                if (shown || (hasLeadingSpot && spot.spotIndex == 0)) {
                  return null;
                }
                shown = true;
                final unit = t.unit.litersPer100km;
                final index = spot.spotIndex;
                return LineTooltipItem(
                  '${fullDateLabel(context, dates[index])}\n',
                  TextStyle(color: style.tooltipText, fontSize: 12),
                  children: [
                    TextSpan(
                      text: '${consumptionFormat.format(rawSpots[index].y)} '
                          '$unit\n',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(
                      text: '${t.statistics.average} : '
                          '${consumptionFormat.format(averageSpots[index].y)}',
                    ),
                  ],
                );
              }).toList();
            },
          ),
          getTouchedSpotIndicator: (bar, indexes) => indexes
              .map(
                (index) => hasLeadingSpot && index == 0
                    ? null
                    : TouchedSpotIndicatorData(
                        FlLine(color: style.border, strokeWidth: 1),
                        FlDotData(
                          getDotPainter: (spot, percent, bar, index) =>
                              FlDotCirclePainter(
                            radius: 4,
                            color: averageColor,
                            strokeWidth: 2,
                            strokeColor: style.tooltipText,
                          ),
                        ),
                      ),
              )
              .toList(),
        ),
      ),
    );
  }
}
