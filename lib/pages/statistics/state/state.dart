import 'package:equatable/equatable.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/period/period.dart';
import 'package:statisfuel/pages/statistics/charts/chart_config.dart';

class StatisticsState extends Equatable {
  final bool isLoading;
  final List<Consumption> consumptions;
  final Period period;

  /// Charts created by the user, displayed after the built-in ones.
  final List<ChartConfig> customCharts;
  final String? errorMessage;
  final String? successMessage;

  const StatisticsState({
    this.isLoading = false,
    this.consumptions = const [],
    this.period = Period.oneYear,
    this.customCharts = const [],
    this.errorMessage,
    this.successMessage,
  });

  StatisticsState copyWith({
    bool? isLoading,
    List<Consumption>? consumptions,
    Period? period,
    List<ChartConfig>? customCharts,
    String? errorMessage,
    String? successMessage,
  }) {
    return StatisticsState(
      isLoading: isLoading ?? this.isLoading,
      consumptions: consumptions ?? this.consumptions,
      period: period ?? this.period,
      customCharts: customCharts ?? this.customCharts,
      errorMessage: errorMessage,
      successMessage: successMessage,
    );
  }

  @override
  List<Object?> get props => [
        isLoading,
        consumptions,
        period,
        customCharts,
        errorMessage,
        successMessage,
      ];
}
