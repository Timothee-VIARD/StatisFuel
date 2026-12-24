import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/theme/accent_color.dart';
import 'package:statisfuel/theme/app_colors.dart';

/// Helpers shared by the statistics charts: month based X axis, nice Y
/// bounds, number formats and theme aware styles.

const double chartLabelFontSize = 10;

/// Empty strip reserved on each side of every chart: on the right, the edge
/// dots can overflow into it instead of being cut, and the plot areas end at
/// the same place on the page; on the left, the same space is kept before
/// the Y axis labels.
const double chartSideMargin = 6;

/// Right axis titles that only reserve [chartSideMargin].
const AxisTitles chartRightTitles = AxisTitles(
  sideTitles: SideTitles(
    showTitles: true,
    reservedSize: chartSideMargin,
    getTitlesWidget: _emptyTitle,
  ),
);

Widget _emptyTitle(double value, TitleMeta meta) => const SizedBox.shrink();

/// Width to reserve for the Y axis labels of a chart: the widest label
/// between [min] and [max] (every [interval]), plus the space fl_chart keeps
/// between a label and the axis, plus [chartSideMargin] before the labels.
double yAxisReservedSize(
  BuildContext context, {
  required double min,
  required double max,
  required double interval,
  required String Function(double value) format,
  required TextStyle style,
}) {
  const axisSpace = 8.0;
  var widest = 0.0;
  for (var value = min; value <= max + interval / 1000; value += interval) {
    final painter = TextPainter(
      text: TextSpan(text: format(value), style: style),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: 1,
    )..layout();
    widest = painter.width > widest ? painter.width : widest;
  }
  return (widest + axisSpace).ceilToDouble() + chartSideMargin;
}

/// Maximum number of labels displayed on the X axis, so that they stay
/// readable on a phone screen.
const int _maxXLabels = 6;

/// Candidate steps (in months) between two X axis labels. Every step divides
/// 12 (or is a multiple of it) so that January is always a labelled month.
const List<int> _monthSteps = [1, 2, 3, 6, 12, 24, 36];

int monthKeyOf(DateTime date) => date.year * 12 + date.month - 1;

DateTime dateFromMonthKey(int key) => DateTime(key ~/ 12, key % 12 + 1);

/// Position of [date] on a month based axis: integer part is the month key,
/// fractional part is the progress inside the month.
double monthPositionOf(DateTime date) {
  final daysInMonth = DateTime(date.year, date.month + 1, 0).day;
  return monthKeyOf(date) + (date.day - 1) / daysInMonth;
}

/// Number of months between two labels for an axis spanning [spanInMonths].
int monthLabelStep(double spanInMonths) {
  for (final step in _monthSteps) {
    if (spanInMonths / step <= _maxXLabels - 1) {
      return step;
    }
  }
  return _monthSteps.last;
}

bool isLabelledMonth(int monthKey, int step) => monthKey % step == 0;

String _languageCode(BuildContext context) =>
    TranslationProvider.of(context).flutterLocale.languageCode;

String _capitalize(String text) =>
    text.isEmpty ? text : text[0].toUpperCase() + text.substring(1);

/// X axis label: short month name, and the year below it for January or
/// for the first label of the axis.
String monthAxisLabel(
  BuildContext context,
  int monthKey, {
  required bool isFirstLabel,
  required int step,
}) {
  final date = dateFromMonthKey(monthKey);
  final year = DateFormat('yyyy', _languageCode(context)).format(date);
  if (step >= 12) {
    return year;
  }
  final month = _capitalize(
    DateFormat(t.global.date.monthShortFormat, _languageCode(context))
        .format(date),
  );
  return date.month == 1 || isFirstLabel ? '$month\n$year' : month;
}

String monthYearLabel(BuildContext context, DateTime date) {
  return _capitalize(
    DateFormat(t.global.date.monthYearFormat, _languageCode(context))
        .format(date),
  );
}

String fullDateLabel(BuildContext context, DateTime date) => DateFormat(
      t.global.date.formatReadable,
      _languageCode(context),
    ).format(date);

/// Rounds a raw interval to 1, 2 or 5 times a power of ten.
double niceInterval(double range, {int targetTicks = 4}) {
  final raw = range / targetTicks;
  if (!raw.isFinite || raw <= 0) {
    return 1;
  }
  final magnitude = pow(10, (log(raw) / ln10).floor()).toDouble();
  final normalized = raw / magnitude;
  final multiplier = normalized <= 1
      ? 1
      : normalized <= 2
          ? 2
          : normalized <= 5
              ? 5
              : 10;
  return multiplier * magnitude;
}

/// Y axis bounds around [values], with a margin so that the curve never
/// touches the chart border, aligned on [interval]. The axis never zooms on
/// less than [minRange].
({double min, double max, double interval}) paddedBounds(
  Iterable<double> values, {
  required double minRange,
  double floor = 0,
}) {
  final minValue = values.reduce(min);
  final maxValue = values.reduce(max);
  final range = max(maxValue - minValue, minRange);
  final interval = niceInterval(range + range * 0.2, targetTicks: 5);
  final margin = range * 0.1;
  final lower = max(floor, ((minValue - margin) / interval).floor() * interval);
  var upper = ((maxValue + margin) / interval).ceil() * interval;
  if (upper <= lower) {
    upper = lower + interval;
  }
  return (min: lower, max: upper, interval: interval);
}

/// Grid, border and tooltip styles that follow the current theme.
class ChartStyle {
  final Color primary;
  final Color accent;
  final Color grid;
  final Color border;
  final Color labels;
  final Color tooltipBackground;
  final Color tooltipText;
  final Color purple;

  const ChartStyle._({
    required this.primary,
    required this.accent,
    required this.grid,
    required this.border,
    required this.labels,
    required this.tooltipBackground,
    required this.tooltipText,
    required this.purple,
  });

  factory ChartStyle.of(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    // Brand blue (lightened in dark mode) and brand green as accent.
    return ChartStyle._(
      primary: accentColorOf(context),
      accent: AppColorsLight.secondary,
      grid: scheme.onSurface.withValues(alpha: 0.10),
      border: scheme.onSurface.withValues(alpha: 0.20),
      labels: scheme.onSurface.withValues(alpha: 0.70),
      tooltipBackground: scheme.inverseSurface,
      tooltipText: scheme.onInverseSurface,
      purple: scheme.brightness == Brightness.dark
          ? const Color(0xFFB794F0)
          : const Color(0xFF9B6BDF),
    );
  }

  /// Color of the series number [index] of a chart: brand blue, brand
  /// green, then orange and purple.
  Color seriesColor(int index) => switch (index % 4) {
        0 => primary,
        1 => accent,
        2 => const Color(0xFFF2994A),
        _ => purple,
      };

  /// Number of colors offered by [seriesColor].
  static const int paletteSize = 4;

  TextStyle get labelStyle =>
      TextStyle(fontSize: chartLabelFontSize, color: labels, height: 1.2);

  FlGridData gridData({required double yInterval}) => FlGridData(
        drawVerticalLine: false,
        horizontalInterval: yInterval,
        getDrawingHorizontalLine: (_) => FlLine(color: grid, strokeWidth: 1),
      );

  FlBorderData get borderData => FlBorderData(
        show: true,
        border: Border(
          bottom: BorderSide(color: border),
          left: BorderSide(color: border),
        ),
      );
}

/// Small coloured legend entry displayed below a chart.
class ChartLegendItem extends StatelessWidget {
  final Color color;
  final String label;
  final bool dashed;

  const ChartLegendItem({
    super.key,
    required this.color,
    required this.label,
    this.dashed = false,
  });

  @override
  Widget build(BuildContext context) {
    final style = ChartStyle.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 6,
      children: [
        Container(
          width: 14,
          height: dashed ? 2 : 4,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        Text(label, style: style.labelStyle.copyWith(fontSize: 11)),
      ],
    );
  }
}

/// Message displayed instead of a chart when there is nothing to draw.
class ChartEmptyMessage extends StatelessWidget {
  const ChartEmptyMessage({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.6,
      child: Center(
        child: Text(
          t.statistics.noDataForPeriod,
          style: ChartStyle.of(context).labelStyle.copyWith(fontSize: 13),
        ),
      ),
    );
  }
}
