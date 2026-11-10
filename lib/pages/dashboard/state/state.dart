import 'package:equatable/equatable.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/period/period.dart';

class DashboardState extends Equatable {
  final Period period;

  /// Edit mode of the dashboard (opened by a long press on a metric). For
  /// now it only allows choosing [period].
  final bool isEditing;
  final Consumption? lastConsumption;
  final double? averageConsumption;
  final double? averageCostPerKm;
  final double? averageDistance;
  final double? totalDistance;
  final double? totalCost;
  final int? totalFillUps;
  final bool isSubmitting;
  final bool isLoading;
  final bool isSuccess;
  final double? infoMessageConsumptionTrend;
  final String? errorMessage;

  const DashboardState({
    this.period = Period.oneYear,
    this.isEditing = false,
    this.lastConsumption,
    this.averageConsumption,
    this.averageCostPerKm,
    this.averageDistance,
    this.totalDistance,
    this.totalCost,
    this.totalFillUps,
    this.isSubmitting = false,
    this.isSuccess = false,
    this.isLoading = false,
    this.infoMessageConsumptionTrend,
    this.errorMessage,
  });

  DashboardState copyWith({
    Period? period,
    bool? isEditing,
    Consumption? lastConsumption,
    double? averageConsumption,
    double? averageCostPerKm,
    double? averageDistance,
    double? totalDistance,
    double? totalCost,
    int? totalFillUps,
    bool? isSubmitting,
    bool? isSuccess,
    bool? isLoading,
    double? infoMessageConsumptionTrend,
    String? errorMessage,
  }) {
    return DashboardState(
      period: period ?? this.period,
      isEditing: isEditing ?? this.isEditing,
      lastConsumption: lastConsumption ?? this.lastConsumption,
      averageConsumption: averageConsumption ?? this.averageConsumption,
      averageCostPerKm: averageCostPerKm ?? this.averageCostPerKm,
      averageDistance: averageDistance ?? this.averageDistance,
      totalDistance: totalDistance ?? this.totalDistance,
      totalCost: totalCost ?? this.totalCost,
      totalFillUps: totalFillUps ?? this.totalFillUps,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isSuccess: isSuccess ?? this.isSuccess,
      isLoading: isLoading ?? this.isLoading,
      infoMessageConsumptionTrend:
          infoMessageConsumptionTrend ?? this.infoMessageConsumptionTrend,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        period,
        isEditing,
        lastConsumption,
        averageConsumption,
        averageCostPerKm,
        averageDistance,
        totalDistance,
        totalCost,
        isSubmitting,
        isLoading,
        isSuccess,
        totalFillUps,
        infoMessageConsumptionTrend,
        errorMessage,
      ];
}
