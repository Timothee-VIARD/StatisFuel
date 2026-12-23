import 'package:equatable/equatable.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/period/period.dart';
import 'package:statisfuel/pages/statistics/statistics_tile.dart';

class StatisticsState extends Equatable {
  final bool isLoading;
  final List<Consumption> consumptions;
  final Period period;

  /// Charts and cards of the page, in display order.
  final List<StatisticsTile> tiles;

  /// False until the saved tiles are read (avoids a flash of the empty
  /// message).
  final bool tilesLoaded;

  /// Edit mode of the page, where the tiles are managed.
  final bool isEditing;
  final String? errorMessage;
  final String? successMessage;

  const StatisticsState({
    this.isLoading = false,
    this.consumptions = const [],
    this.period = Period.oneYear,
    this.tiles = const [],
    this.tilesLoaded = false,
    this.isEditing = false,
    this.errorMessage,
    this.successMessage,
  });

  StatisticsState copyWith({
    bool? isLoading,
    List<Consumption>? consumptions,
    Period? period,
    List<StatisticsTile>? tiles,
    bool? tilesLoaded,
    bool? isEditing,
    String? errorMessage,
    String? successMessage,
  }) {
    return StatisticsState(
      isLoading: isLoading ?? this.isLoading,
      consumptions: consumptions ?? this.consumptions,
      period: period ?? this.period,
      tiles: tiles ?? this.tiles,
      tilesLoaded: tilesLoaded ?? this.tilesLoaded,
      isEditing: isEditing ?? this.isEditing,
      errorMessage: errorMessage,
      successMessage: successMessage,
    );
  }

  @override
  List<Object?> get props => [
        isLoading,
        consumptions,
        period,
        tiles,
        tilesLoaded,
        isEditing,
        errorMessage,
        successMessage,
      ];
}
