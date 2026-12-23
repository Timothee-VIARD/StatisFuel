import 'package:flutter/material.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/card.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/statistics/charts/chart_config.dart';
import 'package:statisfuel/pages/statistics/charts/chart_helpers.dart';
import 'package:statisfuel/theme/app_colors.dart';
import 'package:statisfuel/theme/app_config.dart';

/// Fill-ups with the lowest and the highest consumption (L/100km) since
/// [from] (null: everything); the most recent one wins a tie.
///
/// Null with fewer than two fill-ups whose consumption is known: there is
/// nothing to compare.
({Consumption best, Consumption worst})? bestAndWorstFillUps(
  List<Consumption> data, {
  DateTime? from,
}) {
  double? valueOf(Consumption c) => ChartMetric.litersPer100km.valueOf(c);

  final candidates = [
    for (final consumption in data)
      if ((valueOf(consumption) ?? 0) > 0 &&
          (from == null || !consumption.date.isBefore(from)))
        consumption,
  ]..sort((a, b) => b.date.compareTo(a.date));
  if (candidates.length < 2) {
    return null;
  }

  var best = candidates.first;
  for (final candidate in candidates) {
    if (valueOf(candidate)! < valueOf(best)!) {
      best = candidate;
    }
  }
  // Starts from another fill-up, so that both differ when all are equal.
  var worst = candidates.firstWhere((c) => !identical(c, best));
  for (final candidate in candidates) {
    if (valueOf(candidate)! > valueOf(worst)!) {
      worst = candidate;
    }
  }
  return (best: best, worst: worst);
}

/// Card comparing the best and the worst fill-up of the period.
class BestWorstFillUpCard extends StatelessWidget {
  final List<Consumption> data;

  /// Start of the period (null: everything).
  final DateTime? from;

  const BestWorstFillUpCard({super.key, required this.data, this.from});

  @override
  Widget build(BuildContext context) {
    final result = bestAndWorstFillUps(data, from: from);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return TVCard(
      title: (_) => t.statistics.bestWorstFillUp.title,
      content: result == null
          ? Text(
              t.statistics.bestWorstFillUp.notEnoughData,
              style: ChartStyle.of(context).labelStyle.copyWith(fontSize: 13),
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppConfig.spacing * 2,
              children: [
                Expanded(
                  child: _FillUp(
                    label: t.statistics.bestWorstFillUp.best,
                    icon: Icons.trending_down,
                    color: isDark ? AppColorsDark.good : AppColorsLight.good,
                    consumption: result.best,
                  ),
                ),
                Expanded(
                  child: _FillUp(
                    label: t.statistics.bestWorstFillUp.worst,
                    icon: Icons.trending_up,
                    color: isDark ? AppColorsDark.error : AppColorsLight.error,
                    consumption: result.worst,
                  ),
                ),
              ],
            ),
    );
  }
}

class _FillUp extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final Consumption consumption;

  const _FillUp({
    required this.label,
    required this.icon,
    required this.color,
    required this.consumption,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final detailStyle =
        ChartStyle.of(context).labelStyle.copyWith(fontSize: 12);
    final place = consumption.location?.shortTitle ?? '';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppConfig.spacing / 2,
      children: [
        Row(
          spacing: AppConfig.spacing / 2,
          children: [
            Icon(icon, size: 18, color: color),
            Flexible(child: Text(label, style: textTheme.displaySmall)),
          ],
        ),
        // Shrinks on narrow screens or with a large system font.
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            ChartMetric.litersPer100km.format(consumption.litersPer100km!),
            style: textTheme.displayMedium?.copyWith(color: color),
          ),
        ),
        Text(fullDateLabel(context, consumption.date), style: detailStyle),
        Text(
          ChartMetric.distance.format(consumption.distance!),
          style: detailStyle,
        ),
        if (place.isNotEmpty) Text(place, style: detailStyle),
      ],
    );
  }
}
