import 'package:equatable/equatable.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/period/period.dart';
import 'package:statisfuel/pages/dashboard/cards/dashboard_card.dart';

class DashboardState extends Equatable {
  final Period period;

  /// Edit mode of the dashboard (opened by a long press on a card), to
  /// choose [period] and [cards].
  final bool isEditing;

  /// Cards of the dashboard, in display order.
  final List<DashboardCard> cards;

  /// False until the saved cards are read.
  final bool cardsLoaded;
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

  /// The fill-ups could not be read.
  final bool hasLoadError;

  const DashboardState({
    this.period = Period.oneYear,
    this.isEditing = false,
    this.cards = const [],
    this.cardsLoaded = false,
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
    this.hasLoadError = false,
  });

  /// No fill-up at all, whatever the [period].
  bool get hasNoFillUp =>
      !isLoading && !hasLoadError && lastConsumption == null;

  DashboardState copyWith({
    Period? period,
    bool? isEditing,
    List<DashboardCard>? cards,
    bool? cardsLoaded,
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
    bool? hasLoadError,
  }) {
    return DashboardState(
      period: period ?? this.period,
      isEditing: isEditing ?? this.isEditing,
      cards: cards ?? this.cards,
      cardsLoaded: cardsLoaded ?? this.cardsLoaded,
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
      hasLoadError: hasLoadError ?? this.hasLoadError,
    );
  }

  @override
  List<Object?> get props => [
        period,
        isEditing,
        cards,
        cardsLoaded,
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
        hasLoadError,
      ];
}
