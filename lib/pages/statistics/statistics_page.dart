import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:statisfuel/global/period/period_selector.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/statistics/charts/builtin_charts.dart';
import 'package:statisfuel/pages/statistics/charts/chart_config.dart';
import 'package:statisfuel/pages/statistics/charts/chart_editor.dart';
import 'package:statisfuel/pages/statistics/charts/stat_chart.dart';
import 'package:statisfuel/pages/statistics/state/cubit.dart';
import 'package:statisfuel/pages/statistics/state/state.dart';
import 'package:statisfuel/repositories/consumption/implementation.dart';
import 'package:statisfuel/theme/accent_color.dart';
import 'package:statisfuel/theme/app_config.dart';

class StatisticsPage extends StatelessWidget {
  const StatisticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => StatisticsCubit(
        consumptionRepository: GetIt.I<ConsumptionRepository>(),
      )..loadConsumptions(),
      child: SingleChildScrollView(
        // Space at the bottom so that the last button does not touch the
        // navigation bar.
        padding: const EdgeInsets.fromLTRB(
          AppConfig.padding * 3,
          0,
          AppConfig.padding * 3,
          AppConfig.spacing * 2,
        ),
        child: Column(
          spacing: AppConfig.spacing * 2,
          children: [
            Center(
              child: Text(
                t.statistics.title,
                style: const TextStyle(
                  fontSize: 24,
                  fontFamily: 'MPLUSRounded1c',
                ),
              ),
            ),
            BlocBuilder<StatisticsCubit, StatisticsState>(
              builder: (BuildContext context, StatisticsState state) {
                if (state.isLoading) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
                if (state.errorMessage != null) {
                  return Center(
                    child: Text(state.errorMessage!),
                  );
                }
                final now = DateTime.now();
                final from = state.period.startDate(now);
                // With a period, the axis goes up to today so that the time
                // without any fill-up stays visible.
                final to = from != null ? now : null;
                return Column(
                  spacing: AppConfig.spacing * 2,
                  children: [
                    PeriodSelector(
                      selected: state.period,
                      onChanged: context.read<StatisticsCubit>().setPeriod,
                    ),
                    for (final chart in builtinCharts())
                      StatChart(
                        config: chart,
                        data: state.consumptions,
                        from: from,
                        to: to,
                      ),
                    for (final chart in state.customCharts)
                      StatChart(
                        key: ValueKey(chart.id),
                        config: chart,
                        data: state.consumptions,
                        from: from,
                        to: to,
                        action: _CustomChartMenu(
                          chart: chart,
                          from: from,
                          to: to,
                        ),
                      ),
                    _AddChartButton(from: from, to: to),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

Future<void> _openEditor(
  BuildContext context, {
  ChartConfig? initial,
  DateTime? from,
  DateTime? to,
}) async {
  final cubit = context.read<StatisticsCubit>();
  final chart = await showChartEditor(
    context,
    initial: initial,
    data: cubit.state.consumptions,
    from: from,
    to: to,
  );
  if (chart != null) {
    await cubit.saveChart(chart);
  }
}

/// Opens the chart editor to create a new chart.
class _AddChartButton extends StatelessWidget {
  final DateTime? from;
  final DateTime? to;

  const _AddChartButton({this.from, this.to});

  @override
  Widget build(BuildContext context) {
    final accent = accentColorOf(context);
    return OutlinedButton.icon(
      onPressed: () => _openEditor(context, from: from, to: to),
      style: OutlinedButton.styleFrom(
        foregroundColor: accent,
        side: BorderSide(color: accent.withValues(alpha: 0.4)),
        minimumSize: const Size.fromHeight(44),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
      icon: const Icon(Icons.add),
      label: Text(t.statistics.chart.add),
    );
  }
}

/// "⋮" menu of a chart created by the user: edit or delete it.
class _CustomChartMenu extends StatelessWidget {
  final ChartConfig chart;
  final DateTime? from;
  final DateTime? to;

  const _CustomChartMenu({required this.chart, this.from, this.to});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<VoidCallback>(
      icon: const Icon(Icons.more_vert, size: 20),
      padding: EdgeInsets.zero,
      // Small button, so that the card header keeps its height.
      style: IconButton.styleFrom(
        minimumSize: const Size(28, 28),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      onSelected: (action) => action(),
      itemBuilder: (_) => [
        PopupMenuItem(
          value: () => _openEditor(context, initial: chart, from: from, to: to),
          child: Text(t.statistics.chart.edit),
        ),
        PopupMenuItem(
          value: () => _confirmDelete(context),
          child: Text(t.global.delete),
        ),
      ],
    );
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final cubit = context.read<StatisticsCubit>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(t.global.confirm),
        content: Text(t.statistics.chart.deleteConfirm(title: chart.title)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(t.global.forms.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(t.global.delete),
          ),
        ],
      ),
    );
    if (confirmed ?? false) {
      await cubit.deleteChart(chart.id);
    }
  }
}
