import 'package:equatable/equatable.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/period/period.dart';
import 'package:statisfuel/pages/statistics/charts/chart_config.dart';

class StatisticsState extends Equatable {
  final bool isLoading;
  final List<Consumption> consumptions;
  final Period period;

  /// Charts of the page, in display order (defaults and user charts).
  final List<ChartConfig> charts;

  /// False until the saved charts are read (avoids a flash of the empty
  /// message).
  final bool chartsLoaded;
  final String? errorMessage;
  final String? successMessage;

  const StatisticsState({
    this.isLoading = false,
    this.consumptions = const [],
    this.period = Period.oneYear,
    this.charts = const [],
    this.chartsLoaded = false,
    this.errorMessage,
    this.successMessage,
  });

  StatisticsState copyWith({
    bool? isLoading,
    List<Consumption>? consumptions,
    Period? period,
    List<ChartConfig>? charts,
    bool? chartsLoaded,
    String? errorMessage,
    String? successMessage,
  }) {
    return StatisticsState(
      isLoading: isLoading ?? this.isLoading,
      consumptions: consumptions ?? this.consumptions,
      period: period ?? this.period,
      charts: charts ?? this.charts,
      chartsLoaded: chartsLoaded ?? this.chartsLoaded,
      errorMessage: errorMessage,
      successMessage: successMessage,
    );
  }

  @override
  List<Object?> get props => [
        isLoading,
        consumptions,
        period,
        charts,
        chartsLoaded,
        errorMessage,
        successMessage,
      ];
}
