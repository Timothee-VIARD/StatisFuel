import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/period/period.dart';
import 'package:statisfuel/pages/dashboard/state/state.dart';
import 'package:statisfuel/repositories/consumption/implementation.dart';

class DashboardCubit extends Cubit<DashboardState> {
  final ConsumptionRepository _consumptionRepository;

  DashboardCubit({
    required ConsumptionRepository consumptionRepository,
  })  : _consumptionRepository = consumptionRepository,
        super(
          const DashboardState(
            isLoading: true,
          ),
        ) {
    _loadPeriodAndStats();
  }

  static const String _periodKey = 'dashboard_period';

  /// Restores the period saved in the edit mode, then computes the metrics.
  Future<void> _loadPeriodAndStats() async {
    final preferences = await SharedPreferences.getInstance();
    final storedName = preferences.getString(_periodKey);
    final period = Period.values.where((p) => p.name == storedName).firstOrNull;
    if (period != null && !isClosed) {
      emit(state.copyWith(period: period));
    }
    await getStats();
  }

  void startEditing() {
    if (!state.isEditing) {
      emit(state.copyWith(isEditing: true));
    }
  }

  void stopEditing() {
    if (state.isEditing) {
      emit(state.copyWith(isEditing: false));
    }
  }

  Future<void> createConsumption(Consumption consumption) async {
    try {
      await _consumptionRepository.createConsumption(consumption);
      await getStats();
    } catch (e) {
      emit(
        state.copyWith(
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> setPeriod(Period period) async {
    if (period == state.period) {
      return;
    }
    emit(state.copyWith(period: period));
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_periodKey, period.name);
    await getStats();
  }

  Future<void> getStats() async {
    try {
      // "Tout": no lower bound, every fill-up is after the Unix epoch.
      final startDate = state.period.startDate(DateTime.now()) ??
          DateTime.fromMillisecondsSinceEpoch(0);
      final averageConsumption = await _consumptionRepository
          .getAverageConsumption(startDate: startDate);
      final averageCostPerKm = await _consumptionRepository.getAverageCostPerKm(
        startDate: startDate,
      );
      final lastConsumption = await _consumptionRepository.getLastConsumption();
      final averageDistance =
          await _consumptionRepository.getAverageDistance(startDate: startDate);
      final totalDistance =
          await _consumptionRepository.getTotalDistance(startDate: startDate);
      final totalCost =
          await _consumptionRepository.getTotalCost(startDate: startDate);
      final totalFillUps =
          await _consumptionRepository.getTotalFillUps(startDate: startDate);

      // Without any fill-up in the period, the repository returns 0 for
      // every metric: they are shown as "—" instead of a misleading 0.
      final hasData = totalFillUps > 0;
      final lastLitersPer100km = lastConsumption?.litersPer100km;
      final trend = hasData && lastLitersPer100km != null
          ? lastLitersPer100km - averageConsumption
          : null;

      if (isClosed) {
        return;
      }
      // A new state is built (not copyWith) so that metrics can become null.
      emit(
        DashboardState(
          period: state.period,
          isEditing: state.isEditing,
          isSubmitting: state.isSubmitting,
          isSuccess: state.isSuccess,
          lastConsumption: lastConsumption,
          averageConsumption: hasData ? averageConsumption : null,
          averageCostPerKm: hasData ? averageCostPerKm : null,
          averageDistance: hasData ? averageDistance : null,
          totalDistance: hasData ? totalDistance : null,
          totalCost: hasData ? totalCost : null,
          totalFillUps: totalFillUps,
          infoMessageConsumptionTrend: trend != 0 ? trend : null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
