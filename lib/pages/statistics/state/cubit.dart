import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:statisfuel/global/period/period.dart';
import 'package:statisfuel/pages/statistics/charts/chart_config.dart';
import 'package:statisfuel/repositories/consumption/implementation.dart';

import 'state.dart';

class StatisticsCubit extends Cubit<StatisticsState> {
  final ConsumptionRepository consumptionRepository;

  StatisticsCubit({required this.consumptionRepository})
      : super(const StatisticsState()) {
    _loadCustomCharts();
  }

  static const String _customChartsKey = 'statistics_custom_charts';

  Future<void> loadConsumptions() async {
    emit(state.copyWith(isLoading: true, consumptions: []));
    try {
      final consumptions = await consumptionRepository.getConsumptions();
      emit(state.copyWith(isLoading: false, consumptions: consumptions));
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          consumptions: const [],
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void setPeriod(Period period) {
    emit(state.copyWith(period: period));
  }

  /// Adds [chart], or replaces the saved chart with the same id.
  Future<void> saveChart(ChartConfig chart) async {
    final charts = [...state.customCharts];
    final index = charts.indexWhere((item) => item.id == chart.id);
    if (index >= 0) {
      charts[index] = chart;
    } else {
      charts.add(chart);
    }
    await _storeCustomCharts(charts);
  }

  Future<void> deleteChart(String id) async {
    await _storeCustomCharts(
      state.customCharts.where((chart) => chart.id != id).toList(),
    );
  }

  Future<void> _loadCustomCharts() async {
    try {
      final preferences = await SharedPreferences.getInstance();
      final stored = preferences.getString(_customChartsKey);
      if (stored == null || isClosed) {
        return;
      }
      final charts = [
        for (final item in jsonDecode(stored) as List)
          if (item is Map<String, dynamic>) ChartConfig.fromJson(item),
      ].whereType<ChartConfig>().toList();
      emit(state.copyWith(customCharts: charts));
    } catch (error, stackTrace) {
      // Unreadable saved charts must not prevent the page from working.
      Logger().e(
        'Unable to load the custom charts',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  Future<void> _storeCustomCharts(List<ChartConfig> charts) async {
    if (!isClosed) {
      emit(state.copyWith(customCharts: charts));
    }
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(
      _customChartsKey,
      jsonEncode([for (final chart in charts) chart.toJson()]),
    );
  }
}
