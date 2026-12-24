import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:statisfuel/global/period/period.dart';
import 'package:statisfuel/pages/statistics/charts/chart_config.dart';
import 'package:statisfuel/pages/statistics/statistics_tile.dart';
import 'package:statisfuel/repositories/consumption/implementation.dart';

import 'state.dart';

class StatisticsCubit extends Cubit<StatisticsState> {
  final ConsumptionRepository consumptionRepository;

  StatisticsCubit({required this.consumptionRepository})
      : super(const StatisticsState()) {
    _loadTiles();
  }

  static const String _tilesKey = 'statistics_tiles';

  /// Second version: only the charts were saved, the cards were fixed.
  static const String _legacyChartsKey = 'statistics_charts';

  /// First version: only the charts created by the user were saved, the
  /// default ones were written in the code.
  static const String _legacyCustomChartsKey = 'statistics_custom_charts';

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

  void setPeriod(Period period) {
    emit(state.copyWith(period: period));
  }

  void startEditing() => emit(state.copyWith(isEditing: true));

  void stopEditing() => emit(state.copyWith(isEditing: false));

  /// Moves a tile, with the indexes given by `ReorderableListView`:
  /// [newIndex] counts the moved tile, still at [oldIndex].
  Future<void> moveTile(int oldIndex, int newIndex) async {
    final target = newIndex > oldIndex ? newIndex - 1 : newIndex;
    if (target == oldIndex) {
      return;
    }
    final tiles = [...state.tiles];
    tiles.insert(target, tiles.removeAt(oldIndex));
    await _storeTiles(tiles);
  }

  /// Adds [chart], or replaces the saved chart with the same id.
  Future<void> saveChart(ChartConfig chart) => _saveTile(ChartTile(chart));

  /// Adds a card at the end of the page.
  Future<void> addCard(StatisticsCardType type) => _saveTile(CardTile(type));

  Future<void> _saveTile(StatisticsTile tile) async {
    final tiles = [...state.tiles];
    final index = tiles.indexWhere((item) => item.id == tile.id);
    if (index >= 0) {
      tiles[index] = tile;
    } else {
      tiles.add(tile);
    }
    await _storeTiles(tiles);
  }

  Future<void> deleteTile(String id) =>
      _storeTiles(state.tiles.where((tile) => tile.id != id).toList());

  Future<void> deleteAllTiles() => _storeTiles(const []);

  /// Puts the default tiles back, before the charts of the user (a default
  /// chart still present is replaced by its original version).
  Future<void> restoreDefaultTiles() {
    final defaults = defaultTiles();
    final ids = defaults.map((tile) => tile.id).toSet();
    return _storeTiles([
      ...defaults,
      ...state.tiles.where((tile) => !ids.contains(tile.id)),
    ]);
  }

  Future<void> _loadTiles() async {
    var tiles = <StatisticsTile>[];
    try {
      final preferences = await SharedPreferences.getInstance();
      final stored = preferences.getString(_tilesKey);
      if (stored != null) {
        tiles = _decode(stored);
      } else {
        // First launch, or update from a previous version.
        final charts = preferences.getString(_legacyChartsKey);
        final custom = preferences.getString(_legacyCustomChartsKey);
        tiles = charts != null
            // The cards were displayed above the charts.
            ? [
                ...StatisticsCardType.values.map(CardTile.new),
                ..._decode(charts),
              ]
            : [...defaultTiles(), if (custom != null) ..._decode(custom)];
        await preferences.setString(_tilesKey, _encode(tiles));
        await preferences.remove(_legacyChartsKey);
        await preferences.remove(_legacyCustomChartsKey);
      }
    } catch (error, stackTrace) {
      // Unreadable saved tiles must not prevent the page from working.
      Logger().e(
        'Unable to load the statistics tiles',
        error: error,
        stackTrace: stackTrace,
      );
    }
    if (!isClosed) {
      emit(state.copyWith(tiles: tiles, tilesLoaded: true));
    }
  }

  static List<StatisticsTile> _decode(String stored) => [
        for (final item in jsonDecode(stored) as List)
          if (item is Map<String, dynamic>) StatisticsTile.fromJson(item),
      ].whereType<StatisticsTile>().toList();

  static String _encode(List<StatisticsTile> tiles) =>
      jsonEncode([for (final tile in tiles) tile.toJson()]);

  Future<void> _storeTiles(List<StatisticsTile> tiles) async {
    if (!isClosed) {
      emit(state.copyWith(tiles: tiles));
    }
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_tilesKey, _encode(tiles));
  }
}
