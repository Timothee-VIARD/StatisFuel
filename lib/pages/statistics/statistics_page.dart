import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:statisfuel/global/edit_menu.dart';
import 'package:statisfuel/global/load_error.dart';
import 'package:statisfuel/global/no_fill_up.dart';
import 'package:statisfuel/global/period/period_selector.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/statistics/cards/best_worst_fill_up_card.dart';
import 'package:statisfuel/pages/statistics/cards/monthly_comparison_card.dart';
import 'package:statisfuel/pages/statistics/cards/stations_map_card.dart';
import 'package:statisfuel/pages/statistics/cards/stations_ranking_card.dart';
import 'package:statisfuel/pages/statistics/charts/stat_chart.dart';
import 'package:statisfuel/pages/statistics/state/cubit.dart';
import 'package:statisfuel/pages/statistics/state/state.dart';
import 'package:statisfuel/pages/statistics/statistics_edit_list.dart';
import 'package:statisfuel/pages/statistics/statistics_tile.dart';
import 'package:statisfuel/repositories/consumption/implementation.dart';
import 'package:statisfuel/theme/app_config.dart';

class StatisticsPage extends StatelessWidget {
  const StatisticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => StatisticsCubit(
        consumptionRepository: GetIt.I<ConsumptionRepository>(),
      )..loadConsumptions(),
      child: BlocBuilder<StatisticsCubit, StatisticsState>(
        // The back gesture leaves the edit mode instead of closing the app.
        builder: (context, state) => PopScope(
          canPop: !state.isEditing,
          onPopInvokedWithResult: (didPop, result) {
            if (!didPop) {
              context.read<StatisticsCubit>().stopEditing();
            }
          },
          child: state.isEditing
              ? StatisticsEditList(
                  tiles: state.tiles,
                  padding: _pagePadding,
                  title: _PageHeader(
                    action: EditMenu(
                      onRestoreDefaults:
                          context.read<StatisticsCubit>().restoreDefaultTiles,
                      onDeleteAll:
                          context.read<StatisticsCubit>().deleteAllTiles,
                      deleteAllConfirm: t.statistics.edit.deleteAllConfirm,
                    ),
                  ),
                )
              : SingleChildScrollView(
                  padding: _pagePadding,
                  child: Column(
                    spacing: AppConfig.spacing * 2,
                    children: [
                      const _PageHeader(),
                      _buildContent(context, state),
                    ],
                  ),
                ),
        ),
      ),
    );
  }

  /// Space at the bottom so that the last item does not touch the
  /// navigation bar.
  static const _pagePadding = EdgeInsets.fromLTRB(
    AppConfig.padding * 3,
    0,
    AppConfig.padding * 3,
    AppConfig.spacing * 2,
  );

  Widget _buildContent(BuildContext context, StatisticsState state) {
    if (state.isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }
    final cubit = context.read<StatisticsCubit>();
    if (state.hasLoadError) {
      return LoadError(onRetry: cubit.loadConsumptions);
    }
    if (state.consumptions.isEmpty) {
      return Padding(
        padding: const EdgeInsets.only(top: AppConfig.padding * 15),
        child: NoFillUp(message: t.statistics.noFillUp),
      );
    }
    final now = DateTime.now();
    final from = state.period.startDate(now);
    // With a period, the axis goes up to today so that the time without any
    // fill-up stays visible.
    final to = from != null ? now : null;
    return Column(
      spacing: AppConfig.spacing * 2,
      children: [
        PeriodSelector(
          selected: state.period,
          onChanged: cubit.setPeriod,
        ),
        if (state.tilesLoaded && state.tiles.isEmpty)
          _buildEmptyMessage(context),
        for (final tile in state.tiles)
          _EditTrigger(
            key: ValueKey(tile.id),
            child: switch (tile) {
              ChartTile(:final chart) => StatChart(
                  config: chart,
                  data: state.consumptions,
                  from: from,
                  to: to,
                ),
              CardTile(type: StatisticsCardType.bestWorstFillUp) =>
                BestWorstFillUpCard(data: state.consumptions, from: from),
              CardTile(type: StatisticsCardType.stationsMap) =>
                StationsMapCard(data: state.consumptions, from: from),
              CardTile(type: StatisticsCardType.stationsRanking) =>
                StationsRankingCard(data: state.consumptions, from: from),
              CardTile(type: StatisticsCardType.monthlyComparison) =>
                MonthlyComparisonCard(data: state.consumptions),
            },
          ),
      ],
    );
  }

  /// Without any tile, a button also opens the edit mode.
  Widget _buildEmptyMessage(BuildContext context) {
    return Column(
      spacing: AppConfig.spacing,
      children: [
        Text(
          t.statistics.chart.noCharts,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        OutlinedButton(
          onPressed: context.read<StatisticsCubit>().startEditing,
          child: Text(t.statistics.edit.title),
        ),
      ],
    );
  }
}

/// Opens the edit mode on a long press on [child], as on the dashboard. On the
/// plot of a chart, the long press shows the values instead.
class _EditTrigger extends StatelessWidget {
  final Widget child;

  const _EditTrigger({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: () {
        HapticFeedback.mediumImpact();
        context.read<StatisticsCubit>().startEditing();
      },
      child: child,
    );
  }
}

/// Title centred, with an optional [action] on the right.
class _PageHeader extends StatelessWidget {
  final Widget? action;

  const _PageHeader({this.action});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Text(
          t.statistics.title,
          style: const TextStyle(
            fontSize: 24,
            fontFamily: 'MPLUSRounded1c',
          ),
        ),
        if (action != null)
          Align(alignment: Alignment.centerRight, child: action),
      ],
    );
  }
}
