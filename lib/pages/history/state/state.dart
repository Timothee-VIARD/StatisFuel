import 'package:equatable/equatable.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/pages/history/filters/history_filter.dart';

class HistoryState extends Equatable {
  final bool isLoading;
  /// Every fill-up, the most recent first.
  final List<Consumption> consumptions;
  final HistoryFilter filter;
  final String? errorMessage;
  final String? successMessage;

  const HistoryState({
    this.isLoading = false,
    this.consumptions = const [],
    this.filter = const HistoryFilter(),
    this.errorMessage,
    this.successMessage,
  });

  /// Fill-ups matching [filter].
  List<Consumption> get filteredConsumptions => filter.isEmpty
      ? consumptions
      : consumptions.where(filter.matches).toList();

  HistoryState copyWith({
    bool? isLoading,
    List<Consumption>? consumptions,
    HistoryFilter? filter,
    String? errorMessage,
    String? successMessage,
  }) {
    return HistoryState(
      isLoading: isLoading ?? this.isLoading,
      consumptions: consumptions ?? this.consumptions,
      filter: filter ?? this.filter,
      errorMessage: errorMessage,
      successMessage: successMessage,
    );
  }

  @override
  List<Object?> get props =>
      [isLoading, consumptions, filter, errorMessage, successMessage];
}
