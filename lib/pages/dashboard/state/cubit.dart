import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/period/period.dart';
import 'package:statisfuel/pages/dashboard/cards/dashboard_card.dart';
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
    _loadSettingsAndStats();
  }

  static const String _periodKey = 'dashboard_period';
  static const String _cardsKey = 'dashboard_cards';

  /// Restores the period and the cards saved in the edit mode, then computes the metrics.
  Future<void> _loadSettingsAndStats() async {
    final preferences = await SharedPreferences.getInstance();
    final storedName = preferences.getString(_periodKey);
    final period = Period.values.where((p) => p.name == storedName).firstOrNull;
    if (!isClosed) {
      emit(
        state.copyWith(
          period: period,
          cards: _decodeCards(preferences.getString(_cardsKey)),
          cardsLoaded: true,
        ),
      );
    }
    await getStats();
  }

  static List<DashboardCard> _decodeCards(String? stored) {
    if (stored == null) {
      return defaultDashboardCards();
    }
    try {
      // By type: a card is never displayed twice.
      final cards = <DashboardCardType, DashboardCard>{};
      for (final item in jsonDecode(stored) as List) {
        final card = DashboardCard.fromJson(item as Map<String, dynamic>);
        if (card != null) {
          cards[card.type] = card;
        }
      }
      return cards.values.toList();
    } catch (error, stackTrace) {
      // Unreadable saved cards must not prevent the page from working.
      Logger().e(
        'Unable to load the dashboard cards',
        error: error,
        stackTrace: stackTrace,
      );
      return defaultDashboardCards();
    }
  }

  /// Displays and saves [cards].
  Future<void> setCards(List<DashboardCard> cards) async {
    emit(state.copyWith(cards: cards));
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(
      _cardsKey,
      jsonEncode([for (final card in cards) card.toJson()]),
    );
  }

  /// Adds a card at the end of the dashboard.
  Future<void> addCard(DashboardCardType type) => setCards([
        ...state.cards.where((card) => card.type != type),
        DashboardCard.withDefaultSize(type),
      ]);

  Future<void> removeCard(DashboardCardType type) =>
      setCards(state.cards.where((card) => card.type != type).toList());

  Future<void> removeAllCards() => setCards(const []);

  /// Puts back every card, with the default order and sizes.
  Future<void> restoreDefaultCards() => setCards(defaultDashboardCards());

  /// Switches a card between one and two columns.
  Future<void> toggleCardSize(DashboardCardType type) => setCards([
        for (final card in state.cards)
          card.type == type ? DashboardCard(type, wide: !card.wide) : card,
      ]);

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

  /// False when [consumption] could not be saved.
  Future<bool> createConsumption(Consumption consumption) async {
    try {
      await _consumptionRepository.createConsumption(consumption);
    } catch (error, stackTrace) {
      Logger().e('Save a fill-up', error: error, stackTrace: stackTrace);
      return false;
    }
    // Apart: once saved, an error here must not ask to save again.
    await getStats();
    return true;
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
      final trend = hasData &&
              lastLitersPer100km != null &&
              averageConsumption != null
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
          cards: state.cards,
          cardsLoaded: state.cardsLoaded,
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
    } catch (error, stackTrace) {
      Logger().e('Load the metrics', error: error, stackTrace: stackTrace);
      if (!isClosed) {
        emit(state.copyWith(isLoading: false, hasLoadError: true));
      }
    }
  }
}
