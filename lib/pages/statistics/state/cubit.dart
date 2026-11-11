import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:statisfuel/global/period/period.dart';
import 'package:statisfuel/pages/statistics/charts/chart_config.dart';
import 'package:statisfuel/pages/statistics/charts/default_charts.dart';
import 'package:statisfuel/repositories/consumption/implementation.dart';

import 'state.dart';

class StatisticsCubit extends Cubit<StatisticsState> {
  final ConsumptionRepository consumptionRepository;

  StatisticsCubit({required this.consumptionRepository})
      : super(const StatisticsState()) {
    _loadCharts();
  }

  static const String _chartsKey = 'statistics_charts';

  /// First version: only the charts created by the user were saved, the
  /// default ones were written in the code.
  static const String _legacyCustomChartsKey = 'statistics_custom_charts';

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
    final charts = [...state.charts];
    final index = charts.indexWhere((item) => item.id == chart.id);
    if (index >= 0) {
      charts[index] = chart;
    } else {
      charts.add(chart);
    }
    await _storeCharts(charts);
  }

  Future<void> deleteChart(String id) =>
      _storeCharts(state.charts.where((chart) => chart.id != id).toList());

  Future<void> deleteAllCharts() => _storeCharts(const []);

  /// Puts the default charts back, before the charts of the user (a default
  /// chart still present is replaced by its original version).
  Future<void> restoreDefaultCharts() {
    final defaults = defaultCharts();
    final ids = defaults.map((chart) => chart.id).toSet();
    return _storeCharts([
      ...defaults,
      ...state.charts.where((chart) => !ids.contains(chart.id)),
    ]);
  }

  Future<void> _loadCharts() async {
    var charts = <ChartConfig>[];
    try {
      final preferences = await SharedPreferences.getInstance();
      final stored = preferences.getString(_chartsKey);
      if (stored != null) {
        charts = _decode(stored);
      } else {
        // First launch, or update from the first version: the default
        // charts, then the charts the user had created.
        final legacy = preferences.getString(_legacyCustomChartsKey);
        charts = [...defaultCharts(), if (legacy != null) ..._decode(legacy)];
        await preferences.setString(_chartsKey, _encode(charts));
        await preferences.remove(_legacyCustomChartsKey);
      }
    } catch (error, stackTrace) {
      // Unreadable saved charts must not prevent the page from working.
      Logger().e(
        'Unable to load the charts',
        error: error,
        stackTrace: stackTrace,
      );
    }
    if (!isClosed) {
      emit(state.copyWith(charts: charts, chartsLoaded: true));
    }
  }

  static List<ChartConfig> _decode(String stored) => [
        for (final item in jsonDecode(stored) as List)
          if (item is Map<String, dynamic>) ChartConfig.fromJson(item),
      ].whereType<ChartConfig>().toList();

  static String _encode(List<ChartConfig> charts) =>
      jsonEncode([for (final chart in charts) chart.toJson()]);

  Future<void> _storeCharts(List<ChartConfig> charts) async {
    if (!isClosed) {
      emit(state.copyWith(charts: charts));
    }
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_chartsKey, _encode(charts));
  }
}
