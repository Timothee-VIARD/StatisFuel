import 'package:equatable/equatable.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/period/period.dart';
import 'package:statisfuel/pages/statistics/statistics_tile.dart';

class StatisticsState extends Equatable {
  final bool isLoading;

  /// The fill-ups could not be read.
  final bool hasLoadError;
  final List<Consumption> consumptions;
  final Period period;

  /// Charts and cards of the page, in display order.
  final List<StatisticsTile> tiles;

  /// False until the saved tiles are read (avoids a flash of the empty
  /// message).
  final bool tilesLoaded;

  /// Edit mode of the page, where the tiles are managed.
  final bool isEditing;

  const StatisticsState({
    this.isLoading = false,
    this.hasLoadError = false,
    this.consumptions = const [],
    this.period = Period.oneYear,
    this.tiles = const [],
    this.tilesLoaded = false,
    this.isEditing = false,
  });

  StatisticsState copyWith({
    bool? isLoading,
    bool? hasLoadError,
    List<Consumption>? consumptions,
    Period? period,
    List<StatisticsTile>? tiles,
    bool? tilesLoaded,
    bool? isEditing,
  }) {
    return StatisticsState(
      isLoading: isLoading ?? this.isLoading,
      hasLoadError: hasLoadError ?? this.hasLoadError,
      consumptions: consumptions ?? this.consumptions,
      period: period ?? this.period,
      tiles: tiles ?? this.tiles,
      tilesLoaded: tilesLoaded ?? this.tilesLoaded,
      isEditing: isEditing ?? this.isEditing,
    );
  }

  @override
  List<Object?> get props => [
        isLoading,
        hasLoadError,
        consumptions,
        period,
        tiles,
        tilesLoaded,
        isEditing,
      ];
}
