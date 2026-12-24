import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:statisfuel/collections/consumption/consumption.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/history/filters/history_filter.dart';
import 'package:statisfuel/repositories/consumption/implementation.dart';

import 'state.dart';

class HistoryCubit extends Cubit<HistoryState> {
  final ConsumptionRepository consumptionRepository;

  HistoryCubit({required this.consumptionRepository})
      : super(const HistoryState()) {
    _loadView();
  }

  static const String _calendarKey = 'history_calendar';

  Future<void> _loadView() async {
    final preferences = await SharedPreferences.getInstance();
    if (!isClosed && (preferences.getBool(_calendarKey) ?? false)) {
      emit(state.copyWith(isCalendar: true));
    }
  }

  /// Switches between the list and the calendar; the choice is saved.
  Future<void> toggleView() async {
    final isCalendar = !state.isCalendar;
    emit(state.copyWith(isCalendar: isCalendar));
    final preferences = await SharedPreferences.getInstance();
    await preferences.setBool(_calendarKey, isCalendar);
  }

  Future<void> loadConsumptions() async {
    emit(state.copyWith(isLoading: true, consumptions: []));
    try {
      final consumptions = await consumptionRepository.getConsumptions();
      emit(state.copyWith(isLoading: false, consumptions: consumptions));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  /// Replaces the active filter. The calendar keeps the dates of the list.
  void setFilter(HistoryFilter filter) => emit(
        state.copyWith(
          filter: state.isCalendar
              ? filter.copyWith(
                  from: () => state.filter.from,
                  to: () => state.filter.to,
                )
              : filter,
        ),
      );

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
