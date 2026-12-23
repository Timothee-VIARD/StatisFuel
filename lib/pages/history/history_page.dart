import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:statisfuel/global/snackBar/controllers/cubit.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/history/card.dart';
import 'package:statisfuel/pages/history/filters/filter_bar.dart';
import 'package:statisfuel/pages/history/filters/history_filter.dart';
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
    final ScrollController scrollController = ScrollController();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppConfig.padding * 3),
      child: Column(
        spacing: AppConfig.spacing,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Historique',
                  style: TextStyle(
                    fontSize: 24,
                    fontFamily: 'MPLUSRounded1c',
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const HistoryFilterButton(),
              Directionality(
                textDirection: TextDirection.rtl,
                child: MenuAnchor(
                  builder: (
                    BuildContext context,
                    MenuController controller,
                    Widget? child,
                  ) {
                    return IconButton(
                      icon: const Icon(Icons.more_vert),
                      onPressed: () {
                        controller.open();
                      },
                    );
                  },
                  menuChildren: [
                    MenuItemButton(
                      onPressed: () {
                        context.read<HistoryCubit>().exportToCsv();
                      },
                      child: Text(t.global.exportToCSV),
                    ),
                    MenuItemButton(
                      onPressed: () {
                        context.read<HistoryCubit>().importFromCsv();
                      },
                      child: Text(t.global.importFromCSV),
                    ),
                    MenuItemButton(
                      onPressed: () {
                        context.read<HistoryCubit>().updateAllConsumptions();
                      },
                      child: Text(t.global.updateAll),
                    ),
                    MenuItemButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext contextDialog) {
                            return AlertDialog(
                              title: Text(t.global.confirm),
                              content: Text(t.consumption.warningDeleteAll),
                              actions: [
                                ElevatedButton(
                                  onPressed: () {
                                    Navigator.of(contextDialog).pop();
                                  },
                                  child: Text(t.global.forms.cancel),
                                ),
                                ElevatedButton(
                                  style: TextButton.styleFrom(
                                    backgroundColor: Colors.red,
                                  ),
                                  onPressed: () {
                                    context
                                        .read<HistoryCubit>()
                                        .deleteAllConsumptions();
                                    Navigator.of(contextDialog).pop();
                                  },
                                  child: Text(
                                    t.global.delete,
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                ),
                              ],
                            );
                          },
                        );
                      },
                      child: Text(t.global.deleteAll),
                    ),
                  ],
                ),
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
                    previous.filter != current.filter;
              },
              builder: (context, state) {
                final consumptions = state.filteredConsumptions;
                if (state.isLoading) {
                  return const Center(child: CircularProgressIndicator());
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
                  return MediaQuery.removePadding(
                    context: context,
                    removeTop: true,
                    child: RawScrollbar(
                      controller: scrollController,
                      interactive: true,
                      thumbVisibility: true,
                      crossAxisMargin: -8,
                      radius: const Radius.circular(8),
                      child: RefreshIndicator(
                        onRefresh: () async {
                          context.read<HistoryCubit>().loadConsumptions();
                        },
                        child: ListView.separated(
                          physics: const AlwaysScrollableScrollPhysics(),
                          controller: scrollController,
                          separatorBuilder: (context, index) =>
                              const SizedBox(height: AppConfig.spacing * 2),
                          itemCount: consumptions.length,
                          itemBuilder: (context, index) {
                            final consumption = consumptions[index];
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppConfig.padding,
                              ),
                              child: ConsumptionCard(
                                consumption: consumption,
                                onSave: (consumption, id) {
                                  context
                                      .read<HistoryCubit>()
                                      .updateConsumption(consumption, id!);
                                },
                                onDelete: (id) {
                                  context
                                      .read<HistoryCubit>()
                                      .deleteConsumption(id);
                                },
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
