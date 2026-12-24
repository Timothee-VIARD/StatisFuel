import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:statisfuel/global/load_error.dart';
import 'package:statisfuel/global/snackBar/controllers/cubit.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/history/filters/filter_bar.dart';
import 'package:statisfuel/pages/history/filters/history_filter.dart';
import 'package:statisfuel/pages/history/history_calendar.dart';
import 'package:statisfuel/pages/history/history_list.dart';
import 'package:statisfuel/repositories/consumption/implementation.dart';
import 'package:statisfuel/theme/app_config.dart';

import 'state/cubit.dart';
import 'state/state.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          HistoryCubit(consumptionRepository: GetIt.I<ConsumptionRepository>())
            ..loadConsumptions(),
      child: Builder(
        builder: (context) {
          return const HistoryView();
        },
      ),
    );
  }
}

class HistoryView extends StatelessWidget {
  const HistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppConfig.padding * 3),
      child: Column(
        spacing: AppConfig.spacing,
        children: [
          // Title centred, as on the other pages.
          Stack(
            alignment: Alignment.center,
            children: [
              const Align(
                alignment: Alignment.centerLeft,
                child: _ViewButton(),
              ),
              Text(
                t.history.title,
                style: const TextStyle(
                  fontSize: 24,
                  fontFamily: 'MPLUSRounded1c',
                ),
              ),
              const Align(
                alignment: Alignment.centerRight,
                child: HistoryFilterButton(),
              ),
            ],
          ),
          const HistoryActiveFilters(),
          Expanded(
            child: BlocConsumer<HistoryCubit, HistoryState>(
              listener: (context, state) {
                if (state.errorMessage != null) {
                  context
                      .read<NotificationCubit>()
                      .showError(state.errorMessage!);
                } else if (state.successMessage != null) {
                  context
                      .read<NotificationCubit>()
                      .showSuccess(state.successMessage!);
                }
              },
              buildWhen: (previous, current) {
                return previous.consumptions != current.consumptions ||
                    previous.isLoading != current.isLoading ||
                    previous.hasLoadError != current.hasLoadError ||
                    previous.filter != current.filter ||
                    previous.isCalendar != current.isCalendar;
              },
              builder: (context, state) {
                final consumptions = state.filteredConsumptions;
                if (state.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state.hasLoadError) {
                  return LoadError(
                    onRetry: context.read<HistoryCubit>().loadConsumptions,
                  );
                } else if (consumptions.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: AppConfig.spacing * 2,
                      children: [
                        Icon(
                          Icons.local_gas_station,
                          size: 64,
                          color: Colors.grey[400],
                        ),
                        Text(
                          state.consumptions.isEmpty
                              ? t.consumption.noData
                              : t.history.filters.noResults,
                          style:
                              const TextStyle(fontSize: 18, color: Colors.grey),
                        ),
                        if (state.consumptions.isNotEmpty)
                          OutlinedButton(
                            onPressed: () => context
                                .read<HistoryCubit>()
                                .setFilter(const HistoryFilter()),
                            child: Text(t.history.filters.reset),
                          ),
                      ],
                    ),
                  );
                } else {
                  return state.isCalendar
                      ? HistoryCalendar(
                          // Another filter opens its most recent month.
                          key: ValueKey(state.activeFilter),
                          consumptions: consumptions,
                        )
                      : HistoryList(consumptions: consumptions);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// Switches between the list and the calendar.
class _ViewButton extends StatelessWidget {
  const _ViewButton();

  @override
  Widget build(BuildContext context) {
    final isCalendar = context.select<HistoryCubit, bool>(
      (cubit) => cubit.state.isCalendar,
    );
    return IconButton(
      tooltip:
          isCalendar ? t.history.calendar.showList : t.history.calendar.show,
      onPressed: context.read<HistoryCubit>().toggleView,
      icon: Icon(
        isCalendar ? Icons.view_agenda_outlined : Icons.calendar_month,
      ),
    );
  }
}
