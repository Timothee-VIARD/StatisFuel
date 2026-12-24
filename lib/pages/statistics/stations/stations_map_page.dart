import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:statisfuel/global/card.dart';
import 'package:statisfuel/global/region/app_formats.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/history/card.dart';
import 'package:statisfuel/pages/statistics/stations/station_map.dart';
import 'package:statisfuel/pages/statistics/stations/stations.dart';
import 'package:statisfuel/theme/app_config.dart';
import 'package:statisfuel/utils/date.dart';

/// Full screen map; a tap on a pin shows the details of the station.
class StationsMapPage extends StatefulWidget {
  final List<Station> stations;

  /// See [StationMap.tileProvider].
  final TileProvider Function()? tileProvider;

  const StationsMapPage({super.key, required this.stations, this.tileProvider});

  @override
  State<StationsMapPage> createState() => _StationsMapPageState();
}

class _StationsMapPageState extends State<StationsMapPage> {
  Station? _selected;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(t.statistics.stationsMap.title)),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: StationMap(
                stations: widget.stations,
                isInteractive: true,
                selected: _selected,
                onTap: (station) => setState(() => _selected = station),
                tileProvider: widget.tileProvider,
              ),
            ),
            if (_selected case final station?)
              Padding(
                padding: const EdgeInsets.all(AppConfig.padding * 2),
                child: _StationDetails(station),
              ),
          ],
        ),
      ),
    );
  }
}

class _StationDetails extends StatelessWidget {
  final Station station;

  const _StationDetails(this.station);

  @override
  Widget build(BuildContext context) {
    final price = station.averagePricePerLiter;
    final address = station.address;
    return TVCard(
      title: (_) => address.isEmpty ? t.global.forms.notSpecified : address,
      content: FillUpValues([
        (
          Icons.local_gas_station_outlined,
          t.dashboard.fillUps,
          '${station.fillUps.length}',
        ),
        (
          Icons.sell_outlined,
          t.statistics.stationsMap.averagePrice,
          price == null
              ? '—'
              : AppFormats.withUnit(
                  AppFormats.number('0.000').format(price),
                  AppFormats.pricePerLiter,
                ),
        ),
        (
          Icons.calendar_today_outlined,
          t.statistics.stationsMap.lastFillUp,
          station.lastDate.toFormattedString(),
        ),
      ]),
    );
  }
}
