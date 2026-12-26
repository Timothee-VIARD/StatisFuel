import 'package:flutter/material.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/card.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/statistics/charts/chart_config.dart';
import 'package:statisfuel/pages/statistics/charts/chart_helpers.dart';
import 'package:statisfuel/pages/statistics/stations/stations.dart';
import 'package:statisfuel/theme/accent_color.dart';
import 'package:statisfuel/theme/app_colors.dart';
import 'package:statisfuel/theme/app_config.dart';

typedef RankedStation = ({Station station, double price});

/// Stations of the fill-ups since [from] (null: everything), the lowest
/// average price first; the most used one wins a tie. The stations without
/// any known price are ignored.
List<RankedStation> rankStations(List<Consumption> data, {DateTime? from}) => [
      for (final station in stationsOf(data, from: from))
        if (station.averagePricePerLiter case final price? when price > 0)
          (station: station, price: price),
    ]..sort((a, b) {
        final byPrice = a.price.compareTo(b.price);
        return byPrice != 0
            ? byPrice
            : b.station.fillUps.length.compareTo(a.station.fillUps.length);
      });

/// Card ranking the stations of the period, from the cheapest one.
class StationsRankingCard extends StatefulWidget {
  final List<Consumption> data;

  /// Start of the period (null: everything).
  final DateTime? from;

  const StationsRankingCard({super.key, required this.data, this.from});

  @override
  State<StationsRankingCard> createState() => _StationsRankingCardState();
}

class _StationsRankingCardState extends State<StationsRankingCard> {
  /// Stations displayed before "show all".
  static const _collapsedCount = 5;

  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final texts = t.statistics.stationsRanking;
    final stations = rankStations(widget.data, from: widget.from);
    return TVCard(
      title: (_) => texts.title,
      content: stations.length < 2
          ? Text(
              texts.notEnoughData,
              style: ChartStyle.of(context).labelStyle.copyWith(fontSize: 13),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppConfig.spacing * 1.5,
              children: [
                for (final (index, item) in stations
                    .take(_isExpanded ? stations.length : _collapsedCount)
                    .indexed)
                  _RankedStationRow(rank: index + 1, item: item),
                if (stations.length > _collapsedCount)
                  TextButton(
                    onPressed: () => setState(() => _isExpanded = !_isExpanded),
                    style: TextButton.styleFrom(
                      foregroundColor: accentColorOf(context),
                    ),
                    child: Text(
                      _isExpanded
                          ? texts.showLess
                          : texts.showAll(count: stations.length),
                    ),
                  ),
              ],
            ),
    );
  }
}

class _RankedStationRow extends StatelessWidget {
  final int rank;
  final RankedStation item;

  const _RankedStationRow({required this.rank, required this.item});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final good = isDark ? AppColorsDark.good : AppColorsLight.good;
    final color = rank == 1 ? good : null;
    final address = item.station.address;
    return Row(
      spacing: AppConfig.spacing,
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 20),
          child: Text(
            '$rank',
            style: textTheme.displaySmall?.copyWith(color: color),
            textAlign: TextAlign.center,
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                address.isEmpty ? t.global.forms.notSpecified : address,
                style: textTheme.bodyMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                t.statistics.stationsRanking
                    .fillUps(n: item.station.fillUps.length),
                style: ChartStyle.of(context).labelStyle.copyWith(fontSize: 12),
              ),
            ],
          ),
        ),
        Text(
          ChartMetric.pricePerLiter.format(item.price, precise: true),
          style: textTheme.displaySmall?.copyWith(color: color),
        ),
      ],
    );
  }
}
