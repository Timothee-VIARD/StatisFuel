import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:statisfuel/collections/consumption/consumption.dart';
import 'package:statisfuel/i18n/strings.g.dart';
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

  Future<void> updateConsumption(Consumption consumption) async {
    try {
      await consumptionRepository.replaceConsumption(consumption);
      emit(
        state.copyWith(
          isLoading: false,
          consumptions: state.consumptions
              .map((c) => c.id == consumption.id ? consumption : c)
              .toList(growable: false)
            ..sort(
              (a, b) => (b.date).compareTo(a.date),
            ),
          successMessage: t.history.messages.updated,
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
          successMessage: t.history.messages.deleted,
        ),
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }
}
