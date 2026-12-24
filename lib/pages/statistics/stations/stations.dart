import 'package:latlong2/latlong.dart';
import 'package:statisfuel/collections/collections.dart';

/// Two fill-ups closer than this are at the same station: the position is
/// the one of the phone, a bit different each time.
const double _sameStationMeters = 200;

/// A place with at least one fill-up.
class Station {
  /// The most recent first, not empty.
  final List<Consumption> fillUps;

  /// Average of the positions of [fillUps].
  final LatLng position;

  const Station({required this.fillUps, required this.position});

  /// Most recent known address; empty when unknown.
  String get address => fillUps
      .map((item) => item.location?.title ?? '')
      .firstWhere((title) => title.isNotEmpty, orElse: () => '');

  /// Null when no price is known.
  double? get averagePricePerLiter {
    final prices = fillUps.map((item) => item.pricePerLiter).nonNulls.toList();
    return prices.isEmpty
        ? null
        : prices.reduce((a, b) => a + b) / prices.length;
  }

  DateTime get lastDate => fillUps.first.date;
}

/// Stations of the fill-ups since [from] (null: everything), the most used
/// first. The fill-ups without position are ignored.
List<Station> stationsOf(List<Consumption> data, {DateTime? from}) {
  const distance = Distance();
  final located = [
    for (final item in data)
      if (from == null || !item.date.isBefore(from))
        if (_positionOf(item) case final position?) (item, position),
  ]..sort((a, b) => b.$1.date.compareTo(a.$1.date));

  final stations = <Station>[];
  for (final (item, position) in located) {
    var nearest = -1;
    var nearestMeters = _sameStationMeters;
    for (final (index, station) in stations.indexed) {
      final meters = distance.as(
        LengthUnit.Meter,
        station.position,
        position,
      );
      if (meters <= nearestMeters) {
        nearest = index;
        nearestMeters = meters;
      }
    }
    if (nearest < 0) {
      stations.add(Station(fillUps: [item], position: position));
      continue;
    }
    final station = stations[nearest];
    final count = station.fillUps.length;
    double average(double current, double added) =>
        (current * count + added) / (count + 1);
    stations[nearest] = Station(
      fillUps: [...station.fillUps, item],
      position: LatLng(
        average(station.position.latitude, position.latitude),
        average(station.position.longitude, position.longitude),
      ),
    );
  }
  return stations..sort((a, b) => b.fillUps.length.compareTo(a.fillUps.length));
}

/// Null when unknown or not usable.
LatLng? _positionOf(Consumption item) {
  final latitude = item.location?.latitude;
  final longitude = item.location?.longitude;
  // The map cannot display the poles.
  return latitude != null &&
          longitude != null &&
          latitude.abs() <= 85 &&
          longitude.abs() <= 180
      ? LatLng(latitude, longitude)
      : null;
}
