import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/statistics/charts/chart_helpers.dart';
import 'package:statisfuel/pages/statistics/charts/daily_consumption.dart';
import 'package:statisfuel/pages/statistics/charts/monthly_expenses.dart';
import 'package:statisfuel/pages/statistics/state/cubit.dart';
import 'package:statisfuel/pages/statistics/state/period.dart';
import 'package:statisfuel/pages/statistics/state/state.dart';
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
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppConfig.padding * 3,
          // vertical: AppConfig.padding,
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
                    _PeriodSelector(
                      selected: state.period,
                      onChanged: context.read<StatisticsCubit>().setPeriod,
                    ),
                    DailyConsumptionChart(
                      data: state.consumptions,
                      from: from,
                      to: to,
                    ),
                    MonthlyExpensesChart(
                      data: state.consumptions,
                      from: from,
                      to: to,
                    ),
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

/// Compact segmented control in the same family as the app navigation bar
/// (see `CustomNavigationBar`): same light pill, but the selected period is a
/// flat light blue tint instead of a raised white tab, so that it reads as a
/// filter of the page content rather than as navigation.
class _PeriodSelector extends StatelessWidget {
  final StatisticsPeriod selected;
  final ValueChanged<StatisticsPeriod> onChanged;

  const _PeriodSelector({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final periods = StatisticsPeriod.values;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainer,
        borderRadius: const BorderRadius.all(Radius.circular(10)),
      ),
      padding: const EdgeInsets.all(2),
      child: Row(
        children: [
          for (var i = 0; i < periods.length; i++) ...[
            if (i > 0)
              SizedBox(
                height: 10,
                child: VerticalDivider(
                  width: 1,
                  thickness: 1,
                  // Hidden next to the selected item, like the navigation bar.
                  color: periods[i] == selected || periods[i - 1] == selected
                      ? Colors.transparent
                      : colorScheme.primary.withValues(alpha: 0.2),
                ),
              ),
            Expanded(
              child: _PeriodItem(
                label: periods[i].label,
                isSelected: periods[i] == selected,
                onTap: () => onChanged(periods[i]),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _PeriodItem extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _PeriodItem({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    // Same blue as the charts (lighter in dark mode, where the theme primary
    // color is almost white).
    final accent = ChartStyle.of(context).primary;

    return Semantics(
      button: true,
      selected: isSelected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          height: 30,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: accent.withValues(alpha: isSelected ? 0.12 : 0),
            borderRadius: const BorderRadius.all(Radius.circular(8)),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: isSelected
                  ? accent
                  : colorScheme.onSurface.withValues(alpha: 0.65),
              fontSize: 13,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              fontFamily: 'Roboto',
            ),
          ),
        ),
      ),
    );
  }
}
