import 'package:isar_community/isar.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/region/app_formats.dart';
import 'package:statisfuel/utils/csv.dart';

import '../repository_base.dart';
import 'fill_up_csv.dart';
import 'interface.dart';

class ConsumptionRepository extends RepositoryBase
    implements IConsumptionRepository {
  late final Future<void> _initFuture;

  ConsumptionRepository() {
    _initFuture = _init();
  }

  Future<void> _init() async {
    isar = await getIsar([ConsumptionSchema]);
  }

  Future<void> _ensureReady() => _initFuture;

  @override
  Future<List<Consumption>> getConsumptions() async {
    await _ensureReady();
    final consumptions =
        await isar.collection<Consumption>().where().sortByDateDesc().findAll();
    // The saved ratios ignore the other fill-ups, which may have changed.
    computeRatios(consumptions);
    return consumptions;
  }

  @override
  Future<Consumption?> getConsumption(int id) async {
    await _ensureReady();
    return isar.collection<Consumption>().get(id);
  }

  @override
  Future<Consumption?> getLastConsumption() async =>
      (await getConsumptions()).firstOrNull;

  @override
  Future<void> createConsumption(Consumption consumption) async {
    await _ensureReady();
    await isar.writeTxn(() async {
      await isar.collection<Consumption>().put(consumption);
    });
  }

  // Same id: the saved fill-up is replaced.
  @override
  Future<void> replaceConsumption(Consumption consumption) =>
      createConsumption(consumption);

  @override
  Future<void> deleteConsumption(int id) async {
    await _ensureReady();
    await isar.writeTxn(() async {
      await isar.collection<Consumption>().delete(id);
    });
  }

  @override
  Future<void> deleteAllConsumptions() async {
    await _ensureReady();
    await isar.writeTxn(() async {
      await isar.collection<Consumption>().clear();
    });
  }

  @override
  Future<void> replaceAllConsumptions(List<Consumption> consumptions) async {
    await _ensureReady();
    await isar.writeTxn(() async {
      await isar.collection<Consumption>().clear();
      await isar.collection<Consumption>().putAll(consumptions);
    });
  }

  @override
  Future<void> exportToCsv() async =>
      CsvUtils.save(FillUpCsv.encode(await getConsumptions()));

  @override
  Future<({int added, int skipped})> importFromCsv() async {
    // Every line is read before saving: a damaged file adds nothing.
    final imported = FillUpCsv.decode(
      await CsvUtils.pick(),
      monthFirst: AppFormats.date == AppDateFormat.monthDayYear,
    );
    final added =
        FillUpCsv.withoutDuplicates(imported, await getConsumptions());
    await isar.writeTxn(
      () => isar.collection<Consumption>().putAll(added),
    );
    return (added: added.length, skipped: imported.length - added.length);
  }

  @override
  Future<double?> getAverageConsumption({
    required DateTime startDate,
    DateTime? endDate,
  }) =>
      _averageOf((c) => c.litersPer100km, startDate, endDate);

  @override
  Future<double?> getAverageCostPerKm({
    required DateTime startDate,
    DateTime? endDate,
  }) =>
      _averageOf((c) => c.costPerKm, startDate, endDate);

  /// From every fill-up: the first one of the period may complete partial
  /// fill-ups made before it.
  Future<double?> _averageOf(
    double? Function(Consumption consumption) valueOf,
    DateTime start,
    DateTime? end,
  ) async {
    final last = end ?? DateTime.now();
    final values = [
      for (final consumption in await getConsumptions())
        if (!consumption.date.isBefore(start) &&
            !consumption.date.isAfter(last))
          if (valueOf(consumption) case final value?) value,
    ];
    return values.isEmpty
        ? null
        : values.reduce((a, b) => a + b) / values.length;
  }

  @override
  Future<double> getAverageDistance({
    required DateTime startDate,
    DateTime? endDate,
  }) async {
    await _ensureReady();
    final average = await isar
        .collection<Consumption>()
        .where()
        .dateBetween(startDate, endDate ?? DateTime.now())
        .distanceProperty()
        .average();

    return average.isNaN ? 0 : average;
  }

  @override
  Future<double> getTotalDistance({
    required DateTime startDate,
    DateTime? endDate,
  }) async {
    await _ensureReady();
    final total = await isar
        .collection<Consumption>()
        .where()
        .dateBetween(startDate, endDate ?? DateTime.now())
        .distanceProperty()
        .sum();

    return total.isNaN ? 0 : total;
  }

  @override
  Future<double> getTotalCost({
    required DateTime startDate,
    DateTime? endDate,
  }) async {
    await _ensureReady();
    final total = await isar
        .collection<Consumption>()
        .where()
        .dateBetween(startDate, endDate ?? DateTime.now())
        .totalPriceProperty()
        .sum();

    return total.isNaN ? 0 : total;
  }

  @override
  Future<int> getTotalFillUps({
    required DateTime startDate,
    DateTime? endDate,
  }) async {
    await _ensureReady();
    final total = await isar
        .collection<Consumption>()
        .where()
        .dateBetween(startDate, endDate ?? DateTime.now())
        .count();

    return total;
  }
}
