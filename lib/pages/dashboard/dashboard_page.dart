import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:intl/intl.dart';
import 'package:statisfuel/global/dashed_arrow.dart';
import 'package:statisfuel/global/period/period.dart';
import 'package:statisfuel/global/widget.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/dashboard/dialogs/new_consumption_dialog.dart';
import 'package:statisfuel/pages/dashboard/edit_panel.dart';
import 'package:statisfuel/pages/dashboard/state/cubit.dart';
import 'package:statisfuel/pages/dashboard/state/state.dart';
import 'package:statisfuel/pages/dashboard/stats_card.dart';
import 'package:statisfuel/repositories/consumption/implementation.dart';
import 'package:statisfuel/theme/app_config.dart';
import 'package:statisfuel/theme/app_theme_config.dart';
import 'package:statisfuel/utils/date.dart';
import 'package:statisfuel/utils/num.dart';

typedef Selector<T> = BlocSelector<DashboardCubit, DashboardState, T>;

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DashboardCubit(
        consumptionRepository: GetIt.I<ConsumptionRepository>(),
      ),
      child: Builder(
        builder: (context) {
          return const DashboardView();
        },
      ),
    );
  }
}

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  /// Back to the top of the page: the edit panel (entering the edit mode)
  /// or the title (leaving it) is visible. Only this vertical scroll view
  /// moves, not the horizontal page view that contains the page.
  void _scrollToTop() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = context.select<DashboardCubit, bool>(
      (cubit) => cubit.state.isEditing,
    );
    // The back gesture leaves the edit mode instead of closing the app.
    return PopScope(
      canPop: !isEditing,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          context.read<DashboardCubit>().stopEditing();
        }
      },
      child: BlocListener<DashboardCubit, DashboardState>(
        listenWhen: (previous, current) =>
            previous.isEditing != current.isEditing,
        listener: (context, state) => _scrollToTop(),
        child: _buildContent(context),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppConfig.padding * 3),
      child: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          spacing: AppConfig.spacing * 2,
          children: [
            // The edit panel is grouped with the title: hidden, it takes no
            // space (not even the spacing of the page column).
            Column(
              children: [
                Center(
                  child: Text(
                    t.dashboard.title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontFamily: 'MPLUSRounded1c',
                    ),
                  ),
                ),
                const DashboardEditPanel(),
              ],
            ),
            buildInfoCard(),
            IntrinsicHeight(
              child: Row(
                spacing: AppConfig.spacing * 2,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: StatsCardIcon<double?>(
                      title: t.dashboard.averageConsumption,
                      selector: (state) => state.averageConsumption,
                      formatter: (value) =>
                          value.toFormattedString(unit: t.unit.litersPer100km),
                      icon: Icons.speed,
                    ),
                  ),
                  Expanded(
                    child: StatsCardIcon<double?>(
                      title: t.dashboard.averageCostPerKm,
                      selector: (state) => state.averageCostPerKm,
                      formatter: (value) => value.toFormattedString(
                        unit: t.unit.costPerKm,
                        format: NumberFormat('#,##0.000', 'fr_FR'),
                      ),
                      icon: Icons.trending_flat,
                    ),
                  ),
                ],
              ),
            ),
            buildAddConsumptionButton(context),
            buildLastConsumptionInfo(),
            buildAverageDistance(),
            IntrinsicHeight(
              child: Row(
                spacing: AppConfig.spacing * 2,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: StatsCardIcon<double?>(
                      title: t.dashboard.distanceDriven,
                      selector: (state) => state.totalDistance,
                      formatter: (value) => value.toFormattedString(
                        unit: t.unit.distance,
                        format: NumberFormat('#,##0', 'fr_FR'),
                      ),
                      icon: Icons.directions_car,
                    ),
                  ),
                  Expanded(
                    child: StatsCardIcon<double?>(
                      title: t.dashboard.expense,
                      selector: (state) => state.totalCost,
                      formatter: (value) => value.toFormattedString(
                        unit: t.unit.price,
                      ),
                      icon: Icons.euro,
                    ),
                  ),
                ],
              ),
            ),
            StatsCardIcon<int?>(
              title: t.dashboard.fillUps,
              selector: (state) => state.totalFillUps,
              formatter: (value) => value.toString(),
              icon: Icons.local_gas_station,
            ),
          ],
        ),
      ),
    );
  }
}

Widget buildAverageDistance() {
  return DashboardEditTrigger(
    child: TVCard(
      title: (context) => t.dashboard.averageDistanceBetweenFillUps,
      content: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: double.infinity),
        child: Selector(
          selector: (state) => (
            value: state.averageDistance,
            isLoading: state.isLoading,
            lastConsumption: state.lastConsumption
          ),
          builder: (context, data) {
            if (data.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            return Column(
              spacing: AppConfig.spacing,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    Text(
                      data.value == null
                          ? noValue
                          : data.value.toFormattedString(unit: t.unit.distance),
                      style: Theme.of(context).textTheme.displayLarge,
                    ),
                  ],
                ),
                Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: Theme.of(context)
                            .colorScheme
                            .primary
                            .withValues(alpha: 0.20),
                      ),
                      padding: const EdgeInsets.all(5),
                      child: Icon(
                        Icons.directions_car,
                        size: 48,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    const Expanded(child: DashedArrow()),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: Theme.of(context)
                            .colorScheme
                            .primary
                            .withValues(alpha: 0.20),
                      ),
                      padding: const EdgeInsets.all(5),
                      child: Icon(
                        Icons.local_gas_station,
                        size: 48,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ],
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: RichText(
                    text: TextSpan(
                      text:
                          '${t.dashboard.estimatedDistanceBeforeNextFillUp} : ',
                      style: Theme.of(context).textTheme.bodyMedium,
                      children: [
                        TextSpan(
                          text: data.lastConsumption?.distance
                              .toFormattedString(unit: t.unit.distance),
                          style: Theme.of(context).textTheme.displaySmall,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    ),
  );
}

Widget buildAddConsumptionButton(BuildContext context) {
  return TVCard(
    title: (context) => t.dashboard.quickAction,
    content: ConstrainedBox(
      constraints: const BoxConstraints(minWidth: double.infinity),
      child: Column(
        spacing: AppConfig.spacing,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            onPressed: () => buildItemCreation(context),
            icon: Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                color: Theme.of(context)
                    .colorScheme
                    .secondary
                    .withValues(alpha: 0.20),
              ),
              child: Icon(
                Icons.add,
                size: 48,
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
          ),
          Text(t.dashboard.addConsumption),
        ],
      ),
    ),
  );
}

Widget buildLastConsumptionInfo() {
  return TVCard(
    title: (context) => t.dashboard.lastConsumptionInfo,
    content: ConstrainedBox(
      constraints: const BoxConstraints(minWidth: double.infinity),
      child: Selector(
        selector: (state) => state.lastConsumption,
        builder: (context, value) {
          Widget row({
            required IconData icon,
            required String label,
          }) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  spacing: AppConfig.spacing * 2,
                  children: [
                    Icon(
                      icon,
                      size: 18,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    Text(
                      label,
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                  ],
                ),
              ],
            );
          }

          return IntrinsicHeight(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  spacing: AppConfig.spacing,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    row(
                      icon: Icons.calendar_today,
                      label: t.dashboard.date,
                    ),
                    row(
                      icon: Icons.price_change_outlined,
                      label: t.dashboard.literPrice,
                    ),
                    row(
                      icon: Icons.local_gas_station,
                      label: t.dashboard.volume,
                    ),
                    row(
                      icon: Icons.money,
                      label: t.dashboard.cost,
                    ),
                    row(
                      icon: Icons.directions_car,
                      label: t.dashboard.distance,
                    ),
                    row(
                      icon: Icons.speed,
                      label: t.dashboard.consumption,
                    ),
                  ],
                ),
                IntrinsicWidth(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        (value?.date).toFormattedString(),
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                      Text(
                        (value?.pricePerLiter).toFormattedString(
                          unit: t.unit.pricePerLiter,
                        ),
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                      Text(
                        (value?.liters).toFormattedString(
                          unit: t.unit.volume,
                        ),
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                      Text(
                        (value?.totalPrice).toFormattedString(
                          unit: t.unit.price,
                        ),
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                      Text(
                        (value?.distance).toFormattedString(
                          unit: t.unit.distance,
                        ),
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                      Text(
                        (value?.litersPer100km).toFormattedString(
                          unit: t.unit.litersPer100km,
                        ),
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    ),
  );
}

Widget buildInfoCard() {
  return StatsCard<double?>(
    title: t.dashboard.info,
    selector: (state) => state.infoMessageConsumptionTrend,
    content: (value) => Builder(
      builder: (context) {
        final colors = Theme.of(context).brightness == Brightness.dark
            ? AppColorScheme.dark()
            : AppColorScheme.light();

        Color tileColor = value != null && value > 0
            ? colors.error.withValues(alpha: 0.20)
            : colors.good.withValues(alpha: 0.20);

        Color textColor =
            value != null && value > 0 ? colors.error : colors.good;

        String prefix = value != null && value > 0 ? '+' : '';

        return Container(
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: tileColor,
          ),
          child: Row(
            spacing: AppConfig.spacing,
            children: [
              Icon(
                Icons.warning_rounded,
                size: 48,
                color: textColor,
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value == null
                        ? noValue
                        : '$prefix${value.toFormattedString(unit: t.unit.litersPer100km)}',
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                          color: textColor,
                        ),
                  ),
                  Text(
                    t.dashboard.comparedToAverage(
                      period: context
                          .select<DashboardCubit, Period>(
                            (cubit) => cubit.state.period,
                          )
                          .rangeLabel,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    ),
  );
}
