import 'package:equatable/equatable.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/pages/history/filters/history_filter.dart';

class HistoryState extends Equatable {
  final bool isLoading;

  /// The fill-ups could not be read.
  final bool hasLoadError;

  /// Every fill-up, the most recent first.
  final List<Consumption> consumptions;
  /// As chosen, see [activeFilter].
  final HistoryFilter filter;

  /// Calendar view instead of the list.
  final bool isCalendar;
  final String? errorMessage;
  final String? successMessage;

  const HistoryState({
    this.isLoading = false,
    this.hasLoadError = false,
    this.consumptions = const [],
    this.filter = const HistoryFilter(),
    this.isCalendar = false,
    this.errorMessage,
    this.successMessage,
  });

  /// Filter of the current view: the calendar already browses the dates, so
  /// the ones of [filter] only apply to the list.
  HistoryFilter get activeFilter => isCalendar ? filter.withoutDates : filter;

  /// Fill-ups matching [activeFilter].
  List<Consumption> get filteredConsumptions => activeFilter.isEmpty
      ? consumptions
      : consumptions.where(activeFilter.matches).toList();

  HistoryState copyWith({
    bool? isLoading,
    bool? hasLoadError,
    List<Consumption>? consumptions,
    HistoryFilter? filter,
    bool? isCalendar,
    String? errorMessage,
    String? successMessage,
  }) {
    return HistoryState(
      isLoading: isLoading ?? this.isLoading,
      hasLoadError: hasLoadError ?? this.hasLoadError,
      consumptions: consumptions ?? this.consumptions,
      filter: filter ?? this.filter,
      isCalendar: isCalendar ?? this.isCalendar,
      errorMessage: errorMessage,
      successMessage: successMessage,
    );
  }

  @override
  List<Object?> get props => [
        isLoading,
        hasLoadError,
        consumptions,
        filter,
        isCalendar,
        errorMessage,
        successMessage,
      ];
}
