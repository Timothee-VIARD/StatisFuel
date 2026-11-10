import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:statisfuel/global/period/period_selector.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/statistics/charts/daily_consumption.dart';
import 'package:statisfuel/pages/statistics/charts/monthly_expenses.dart';
import 'package:statisfuel/pages/statistics/state/cubit.dart';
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
                    PeriodSelector(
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
