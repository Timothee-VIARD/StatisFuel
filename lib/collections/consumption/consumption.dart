import 'package:isar_community/isar.dart';
import 'package:statisfuel/collections/location/location.dart';

part 'consumption.g.dart';

@collection
class Consumption {
  Id id = Isar.autoIncrement;
  @Index()
  DateTime date;
  @Index()
  double? totalPrice;
  @Index()
  double? pricePerLiter;
  @Index()
  double? liters;
  @Index()
  double? distance;
  @Index()
  double? mileage;
  @Index()
  double? litersPer100km;
  @Index()
  double? costPerKm;
  Location? location;

  /// The tank was not filled to the top. False for the fill-ups saved before
  /// this field existed.
  bool isPartial;

  Consumption({
    this.id = Isar.autoIncrement,
    required this.date,
    this.totalPrice,
    this.pricePerLiter,
    this.liters,
    this.distance,
    this.mileage,
    this.location,
    this.isPartial = false,
  }) {
    setRatios();
  }

  /// Computes [litersPer100km] and [costPerKm], with the [partials] made since
  /// the last full tank. Unknown for a partial fill-up, or when a value is
  /// missing.
  void setRatios([List<Consumption> partials = const []]) {
    double? sumOf(double? Function(Consumption fillUp) valueOf) {
      var sum = 0.0;
      for (final fillUp in [...partials, this]) {
        final value = valueOf(fillUp);
        if (value == null) {
          return null;
        }
        sum += value;
      }
      return sum;
    }

    final totalDistance = isPartial ? null : sumOf((c) => c.distance);
    final isKnown = totalDistance != null && totalDistance > 0;
    final totalLiters = isKnown ? sumOf((c) => c.liters) : null;
    final totalCost = isKnown ? sumOf((c) => c.totalPrice) : null;
    litersPer100km =
        totalLiters == null ? null : totalLiters / totalDistance! * 100;
    costPerKm = totalCost == null ? null : totalCost / totalDistance!;
  }

  Consumption copyWith({
    DateTime? date,
    double? totalPrice,
    double? pricePerLiter,
    double? liters,
    double? distance,
    double? mileage,
    Location? location,
    bool? isPartial,
  }) {
    return Consumption(
      id: id,
      date: date ?? this.date,
      totalPrice: totalPrice ?? this.totalPrice,
      pricePerLiter: pricePerLiter ?? this.pricePerLiter,
      liters: liters ?? this.liters,
      distance: distance ?? this.distance,
      mileage: mileage ?? this.mileage,
      location: location ?? this.location,
      isPartial: isPartial ?? this.isPartial,
    );
  }

  bool isComplete() {
    return totalPrice != null &&
        pricePerLiter != null &&
        liters != null &&
        distance != null &&
        mileage != null &&
        location != null;
  }

  @override
  String toString() {
    return 'Consumption{id: $id, date: $date, totalPrice: $totalPrice, pricePerLiter: $pricePerLiter, liters: $liters, distance: $distance, mileage: $mileage, place: $location, isPartial: $isPartial}';
  }
}
