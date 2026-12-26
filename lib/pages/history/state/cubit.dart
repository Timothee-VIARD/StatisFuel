import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:statisfuel/collections/collections.dart';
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
    emit(
      state.copyWith(isLoading: true, hasLoadError: false, consumptions: []),
    );
    try {
      final consumptions = await consumptionRepository.getConsumptions();
      if (!isClosed) {
        emit(state.copyWith(isLoading: false, consumptions: consumptions));
      }
    } catch (error, stackTrace) {
      Logger().e('Load fill-ups', error: error, stackTrace: stackTrace);
      if (!isClosed) {
        emit(state.copyWith(isLoading: false, hasLoadError: true));
      }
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

  /// False when [consumption] could not be saved.
  Future<bool> updateConsumption(Consumption consumption) async {
    try {
      await consumptionRepository.replaceConsumption(consumption);
    } catch (error, stackTrace) {
      Logger().e('Save a fill-up', error: error, stackTrace: stackTrace);
      return false;
    }
    if (!isClosed) {
      final consumptions = state.consumptions
          .map((c) => c.id == consumption.id ? consumption : c)
          .toList(growable: false)
        ..sort((a, b) => b.date.compareTo(a.date));
      // The change may also concern the next full tank.
      computeRatios(consumptions);
      emit(
        state.copyWith(
          consumptions: consumptions,
          successMessage: t.history.messages.updated,
        ),
      );
    }
    return true;
  }

  Future<void> deleteConsumption(int id) async {
    // Also clears the previous message, to show the same one again.
    emit(state.copyWith());
    try {
      await consumptionRepository.deleteConsumption(id);
    } catch (error, stackTrace) {
      Logger().e('Delete a fill-up', error: error, stackTrace: stackTrace);
      if (!isClosed) {
        emit(state.copyWith(errorMessage: t.history.messages.deleteError));
      }
      return;
    }
    if (!isClosed) {
      final consumptions = state.consumptions.where((c) => c.id != id).toList();
      computeRatios(consumptions);
      emit(
        state.copyWith(
          consumptions: consumptions,
          successMessage: t.history.messages.deleted,
        ),
      );
    }
  }
}
