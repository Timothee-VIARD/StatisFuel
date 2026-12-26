import 'package:flutter/material.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/card.dart';
import 'package:statisfuel/global/region/app_formats.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/statistics/charts/chart_config.dart';
import 'package:statisfuel/pages/statistics/charts/chart_helpers.dart';
import 'package:statisfuel/theme/app_colors.dart';
import 'package:statisfuel/theme/app_config.dart';

/// Spending of the last complete month before [now], and of the same month
/// one year earlier. The current month is not finished: it would nearly always
/// look cheaper.
///
/// A total is null when nothing was spent, or when no price is known.
({DateTime month, double? total, DateTime previousMonth, double? previous})
    compareWithLastYear(List<Consumption> data, {required DateTime now}) {
  double? totalOf(DateTime month) {
    final total = data
        .where((c) => monthKeyOf(c.date) == monthKeyOf(month))
        .map(ChartMetric.totalPrice.valueOf)
        .nonNulls
        .fold<double>(0, (sum, price) => sum + price);
    return total > 0 ? total : null;
  }

  final month = DateTime(now.year, now.month - 1);
  final previousMonth = DateTime(month.year - 1, month.month);
  return (
    month: month,
    total: totalOf(month),
    previousMonth: previousMonth,
    previous: totalOf(previousMonth),
  );
}

/// Card comparing the spending of a month with the same month of the previous
/// year. It does not depend on the period of the page.
class MonthlyComparisonCard extends StatelessWidget {
  final List<Consumption> data;

  /// Replaces the current date in the tests.
  final DateTime? now;

  const MonthlyComparisonCard({super.key, required this.data, this.now});

  @override
  Widget build(BuildContext context) {
    final result = compareWithLastYear(data, now: now ?? DateTime.now());
    final labelStyle = ChartStyle.of(context).labelStyle.copyWith(fontSize: 13);
    final total = result.total;
    final previous = result.previous;
    return TVCard(
      title: (_) => t.statistics.monthlyComparison.title,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppConfig.spacing * 1.5,
        children: [
          Text(t.statistics.monthlyComparison.subtitle, style: labelStyle),
          Row(
            spacing: AppConfig.spacing,
            children: [
              Expanded(
                child: _Month(month: result.previousMonth, total: previous),
              ),
              Icon(
                Icons.arrow_forward,
                color: Theme.of(context).colorScheme.onSurface,
              ),
              Expanded(child: _Month(month: result.month, total: total)),
            ],
          ),
          if (total != null && previous != null)
            _Change(ratio: total / previous - 1)
          else
            Text(
              t.statistics.monthlyComparison.notEnoughData,
              style: labelStyle,
              textAlign: TextAlign.center,
            ),
        ],
      ),
    );
  }
}

class _Month extends StatelessWidget {
  final DateTime month;
  final double? total;

  const _Month({required this.month, required this.total});

  @override
  Widget build(BuildContext context) {
    final total = this.total;
    return Column(
      spacing: AppConfig.spacing / 2,
      children: [
        Text(
          monthYearLabel(context, month),
          style: ChartStyle.of(context).labelStyle.copyWith(fontSize: 12),
          textAlign: TextAlign.center,
        ),
        // Shrinks on narrow screens or with a large system font.
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            total == null ? '—' : ChartMetric.totalPrice.format(total),
            style: Theme.of(context).textTheme.displayMedium,
          ),
        ),
      ],
    );
  }
}

/// Difference in percent: red when more was spent, green when less.
class _Change extends StatelessWidget {
  final double ratio;

  const _Change({required this.ratio});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    // As displayed, so that "0,0 %" has neither sign nor color.
    final tenths = (ratio * 1000).round();
    final color = switch (tenths) {
      > 0 => isDark ? AppColorsDark.error : AppColorsLight.error,
      < 0 => isDark ? AppColorsDark.good : AppColorsLight.good,
      _ => Theme.of(context).colorScheme.onSurface,
    };
    final number = AppFormats.number('#,##0.0').format(tenths / 10);
    return Text(
      '${tenths > 0 ? '+' : ''}$number\u00A0%',
      style: Theme.of(context).textTheme.displayLarge?.copyWith(color: color),
      textAlign: TextAlign.center,
    );
  }
}
