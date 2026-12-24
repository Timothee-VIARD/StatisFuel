import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/card.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/statistics/charts/chart_helpers.dart';
import 'package:statisfuel/pages/statistics/stations/station_map.dart';
import 'package:statisfuel/pages/statistics/stations/stations.dart';
import 'package:statisfuel/pages/statistics/stations/stations_map_page.dart';

/// Card with the stations of the period; a tap opens the map in full screen.
class StationsMapCard extends StatelessWidget {
  final List<Consumption> data;

  /// Start of the period (null: everything).
  final DateTime? from;

  /// See [StationMap.tileProvider].
  final TileProvider Function()? tileProvider;

  const StationsMapCard({
    super.key,
    required this.data,
    this.from,
    this.tileProvider,
  });

  @override
  Widget build(BuildContext context) {
    final stations = stationsOf(data, from: from);
    return TVCard(
      title: (_) => t.statistics.stationsMap.title,
      content: stations.isEmpty
          ? Text(
              t.statistics.stationsMap.empty,
              style: ChartStyle.of(context).labelStyle.copyWith(fontSize: 13),
            )
          : ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(8)),
              child: SizedBox(
                height: 220,
                // Fixed, so that the page still scrolls over the map.
                child: StationMap(
                  stations: stations,
                  tileProvider: tileProvider,
                  onTap: (_) => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => StationsMapPage(
                        stations: stations,
                        tileProvider: tileProvider,
                      ),
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}
