import 'package:equatable/equatable.dart';
import 'package:statisfuel/collections/collections.dart';

/// Both ends are included.
typedef PriceRange = ({double min, double max});

/// Station of a fill-up: its address, or an empty string when unknown.
String stationOf(Consumption consumption) => consumption.location?.title ?? '';

/// Filters of the history page. They are combined: a fill-up is displayed
/// when it matches all of them.
class HistoryFilter extends Equatable {
  /// First and last days, both included.
  final DateTime? from;
  final DateTime? to;

  /// See [stationOf]; empty: every station.
  final Set<String> stations;

  final PriceRange? pricePerLiter;
  final PriceRange? totalPrice;

  const HistoryFilter({
    this.from,
    this.to,
    this.stations = const {},
    this.pricePerLiter,
    this.totalPrice,
  });

  bool get hasDates => from != null || to != null;

  HistoryFilter get withoutDates =>
      copyWith(from: () => null, to: () => null);

  /// Number of filters in use.
  int get count => [
        hasDates,
        stations.isNotEmpty,
        pricePerLiter != null,
        totalPrice != null,
      ].where((isUsed) => isUsed).length;

  bool get isEmpty => count == 0;

  bool matches(Consumption consumption) {
    final date = consumption.date;
    final day = DateTime(date.year, date.month, date.day);
    return (from == null || !day.isBefore(from!)) &&
        (to == null || !day.isAfter(to!)) &&
        (stations.isEmpty || stations.contains(stationOf(consumption))) &&
        _isInRange(consumption.pricePerLiter, pricePerLiter) &&
        _isInRange(consumption.totalPrice, totalPrice);
  }

  /// An unknown price only matches when there is no filter on it.
  static bool _isInRange(double? value, PriceRange? range) {
    const tolerance = 1e-6;
    return range == null ||
        (value != null &&
            value >= range.min - tolerance &&
            value <= range.max + tolerance);
  }

  HistoryFilter copyWith({
    DateTime? Function()? from,
    DateTime? Function()? to,
    Set<String>? stations,
    PriceRange? Function()? pricePerLiter,
    PriceRange? Function()? totalPrice,
  }) {
    return HistoryFilter(
      from: from != null ? from() : this.from,
      to: to != null ? to() : this.to,
      stations: stations ?? this.stations,
      pricePerLiter:
          pricePerLiter != null ? pricePerLiter() : this.pricePerLiter,
      totalPrice: totalPrice != null ? totalPrice() : this.totalPrice,
    );
  }

  @override
  List<Object?> get props => [from, to, stations, pricePerLiter, totalPrice];
}
