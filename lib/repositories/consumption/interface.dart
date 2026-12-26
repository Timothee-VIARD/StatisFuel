import 'package:statisfuel/collections/collections.dart';

abstract class IConsumptionRepository {
  Future<List<Consumption>> getConsumptions();

  Future<Consumption?> getConsumption(int id);

  Future<Consumption?> getLastConsumption();

  Future<void> createConsumption(Consumption consumption);

  /// Saves every value of [consumption], also the ones that were cleared.
  Future<void> replaceConsumption(Consumption consumption);

  Future<void> deleteConsumption(int id);

  Future<void> deleteAllConsumptions();

  /// Replaces every fill-up, or changes nothing in case of error.
  Future<void> replaceAllConsumptions(List<Consumption> consumptions);

  Future<void> exportToCsv();

  /// Adds the fill-ups of a file, except the ones already saved. Adds nothing
  /// in case of error.
  Future<({int added, int skipped})> importFromCsv();

  /// Null when no consumption is known in the period.
  Future<double?> getAverageConsumption({
    required DateTime startDate,
    DateTime? endDate,
  });

  /// Null when no cost is known in the period.
  Future<double?> getAverageCostPerKm({
    required DateTime startDate,
    DateTime? endDate,
  });

  Future<double> getAverageDistance({
    required DateTime startDate,
    DateTime? endDate,
  });

  Future<double> getTotalDistance({
    required DateTime startDate,
    DateTime? endDate,
  });

  Future<double> getTotalCost({
    required DateTime startDate,
    DateTime? endDate,
  });

  Future<int> getTotalFillUps({
    required DateTime startDate,
    DateTime? endDate,
  });
}
