import 'package:equatable/equatable.dart';
import 'package:statisfuel/collections/collections.dart';

import 'period.dart';

class StatisticsState extends Equatable {
  final bool isLoading;
  final List<Consumption> consumptions;
  final StatisticsPeriod period;
  final String? errorMessage;
  final String? successMessage;

  const StatisticsState({
    this.isLoading = false,
    this.consumptions = const [],
    this.period = StatisticsPeriod.oneYear,
    this.errorMessage,
    this.successMessage,
  });

  StatisticsState copyWith({
    bool? isLoading,
    List<Consumption>? consumptions,
    StatisticsPeriod? period,
    String? errorMessage,
    String? successMessage,
  }) {
    return StatisticsState(
      isLoading: isLoading ?? this.isLoading,
      consumptions: consumptions ?? this.consumptions,
      period: period ?? this.period,
      errorMessage: errorMessage,
      successMessage: successMessage,
    );
  }

  @override
  List<Object?> get props =>
      [isLoading, consumptions, period, errorMessage, successMessage];
}
