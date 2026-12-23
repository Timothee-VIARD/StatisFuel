import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:statisfuel/collections/consumption/consumption.dart';
import 'package:statisfuel/pages/history/filters/history_filter.dart';
import 'package:statisfuel/repositories/consumption/implementation.dart';

import 'state.dart';

class HistoryCubit extends Cubit<HistoryState> {
  final ConsumptionRepository consumptionRepository;

  HistoryCubit({required this.consumptionRepository})
      : super(const HistoryState());

  Future<void> loadConsumptions() async {
    emit(state.copyWith(isLoading: true, consumptions: []));
    try {
      final consumptions = await consumptionRepository.getConsumptions();
      emit(state.copyWith(isLoading: false, consumptions: consumptions));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  void setFilter(HistoryFilter filter) => emit(state.copyWith(filter: filter));

  Future<void> updateConsumption(Consumption consumption, int id) async {
    try {
      await consumptionRepository.updateConsumption(
        id,
        date: consumption.date,
        totalPrice: consumption.totalPrice,
        pricePerLiter: consumption.pricePerLiter,
        liters: consumption.liters,
        distance: consumption.distance,
        mileage: consumption.mileage,
        location: consumption.location,
      );
      emit(
        state.copyWith(
          isLoading: false,
          consumptions: state.consumptions
              .map((c) => c.id == id ? consumption : c)
              .toList(growable: false)
            ..sort(
              (a, b) => (b.date).compareTo(a.date),
            ),
          successMessage: 'Updated consumption',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> deleteConsumption(int id) async {
    emit(state.copyWith(isLoading: true));
    try {
      await consumptionRepository.deleteConsumption(id);
      final consumptions = await consumptionRepository.getConsumptions();
      emit(
        state.copyWith(
          isLoading: false,
          consumptions: consumptions,
          successMessage: 'Deleted consumption',
        ),
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> deleteAllConsumptions() async {
    emit(state.copyWith(isLoading: true));
    try {
      await consumptionRepository.deleteAllConsumptions();
      final consumptions = await consumptionRepository.getConsumptions();
      emit(
        state.copyWith(
          isLoading: false,
          consumptions: consumptions,
          successMessage: 'Deleted all consumptions',
        ),
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> updateAllConsumptions() async {
    emit(state.copyWith(isLoading: true));
    try {
      await consumptionRepository.updateAllConsumptions();
      final consumptions = await consumptionRepository.getConsumptions();
      emit(
        state.copyWith(
          isLoading: false,
          consumptions: consumptions,
          successMessage: 'Updated all consumptions',
        ),
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> exportToCsv() async {
    try {
      await consumptionRepository.exportToCsv();
      emit(state.copyWith(successMessage: 'Exported to CSV'));
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }

  Future<void> importFromCsv() async {
    emit(state.copyWith(isLoading: true));
    try {
      await consumptionRepository.importFromCsv();
      final consumptions = await consumptionRepository.getConsumptions();
      emit(
        state.copyWith(
          isLoading: false,
          consumptions: consumptions,
          successMessage: 'Imported from CSV',
        ),
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }
}
