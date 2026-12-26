import 'consumption.dart';

/// Computes the consumption and the cost per kilometre of every fill-up.
///
/// The fuel burnt is only known between two full tanks. A partial fill-up has
/// no ratio: the next full one counts its liters, price and distance.
void computeRatios(Iterable<Consumption> fillUps) {
  final partials = <Consumption>[];
  for (final fillUp in fillUps.toList()..sort(_byDate)) {
    fillUp.setRatios(partials);
    if (fillUp.isPartial) {
      partials.add(fillUp);
    } else {
      partials.clear();
    }
  }
}

/// Partial fill-ups of [all] made just before [fillUp], since the last full
/// tank. The saved version of [fillUp] is ignored.
List<Consumption> partialsBefore(Consumption fillUp, List<Consumption> all) {
  final previous = [
    for (final other in all)
      if (other.id != fillUp.id && other.date.isBefore(fillUp.date)) other,
  ]..sort(_byDate);
  return previous.reversed.takeWhile((other) => other.isPartial).toList();
}

int _byDate(Consumption a, Consumption b) {
  final order = a.date.compareTo(b.date);
  // Same time, for example dates without hours in an imported file.
  return order != 0 ? order : (a.mileage ?? 0).compareTo(b.mileage ?? 0);
}
