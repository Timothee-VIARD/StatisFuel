import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/dashed_arrow.dart';
import 'package:statisfuel/global/fill_up_form/fill_up_form.dart';
import 'package:statisfuel/global/period/period.dart';
import 'package:statisfuel/global/region/app_formats.dart';
import 'package:statisfuel/global/widget.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/dashboard/cards/dashboard_card.dart';
import 'package:statisfuel/pages/dashboard/state/cubit.dart';
import 'package:statisfuel/pages/dashboard/stats_card.dart';
import 'package:statisfuel/theme/app_config.dart';
import 'package:statisfuel/theme/app_theme_config.dart';
import 'package:statisfuel/utils/date.dart';
import 'package:statisfuel/utils/num.dart';

/// Content of [card]; the cards with a lot of content have a compact version
/// when they only take one column.
Widget buildDashboardCard(BuildContext context, DashboardCard card) {
  return switch (card.type) {
    DashboardCardType.trend => buildInfoCard(wide: card.wide),
    DashboardCardType.averageConsumption => StatsCardIcon<double?>(
        title: card.type.title,
        selector: (state) => state.averageConsumption,
        formatter: (value) =>
            value.toFormattedString(unit: t.unit.litersPer100km),
        icon: card.type.icon,
      ),
    DashboardCardType.averageCostPerKm => StatsCardIcon<double?>(
        title: card.type.title,
        selector: (state) => state.averageCostPerKm,
        formatter: (value) => value.toFormattedString(
          unit: AppFormats.costPerKm,
          format: AppFormats.number('#,##0.000'),
        ),
        icon: card.type.icon,
      ),
    DashboardCardType.addConsumption => buildAddConsumptionButton(context),
    DashboardCardType.lastConsumption =>
      buildLastConsumptionInfo(wide: card.wide),
    DashboardCardType.averageDistance => buildAverageDistance(wide: card.wide),
    DashboardCardType.totalDistance => StatsCardIcon<double?>(
        title: card.type.title,
        selector: (state) => state.totalDistance,
        formatter: (value) => value.toFormattedString(
          unit: t.unit.distance,
          format: AppFormats.number('#,##0'),
        ),
        icon: card.type.icon,
      ),
    DashboardCardType.totalCost => StatsCardIcon<double?>(
        title: card.type.title,
        selector: (state) => state.totalCost,
        formatter: (value) => value.toFormattedString(unit: AppFormats.price),
        icon: card.type.icon,
      ),
    DashboardCardType.fillUps => StatsCardIcon<int?>(
        title: card.type.title,
        selector: (state) => state.totalFillUps,
        formatter: (value) => value.toString(),
        icon: card.type.icon,
      ),
  };
}

Widget buildAverageDistance({required bool wide}) {
  final iconSize = wide ? 48.0 : 24.0;
  return TVCard(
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
                      size: iconSize,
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
                      size: iconSize,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ],
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: RichText(
                  text: TextSpan(
                    text: '${t.dashboard.estimatedDistanceBeforeNextFillUp} : ',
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
            onPressed: () => showFillUpForm(
              context,
              onSave: context.read<DashboardCubit>().createConsumption,
            ),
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

Widget buildLastConsumptionInfo({required bool wide}) {
  List<(IconData, String, String)> rowsOf(Consumption? value) => [
        (
          Icons.calendar_today,
          t.dashboard.date,
          (value?.date).toFormattedString(),
        ),
        (
          Icons.price_change_outlined,
          t.dashboard.literPrice,
          (value?.pricePerLiter).toFormattedString(unit: AppFormats.pricePerLiter),
        ),
        (
          Icons.local_gas_station,
          t.dashboard.volume,
          (value?.liters).toFormattedString(unit: t.unit.volume),
        ),
        (
          Icons.money,
          t.dashboard.cost,
          (value?.totalPrice).toFormattedString(unit: AppFormats.price),
        ),
        (
          Icons.directions_car,
          t.dashboard.distance,
          (value?.distance).toFormattedString(unit: t.unit.distance),
        ),
        (
          Icons.speed,
          t.dashboard.consumption,
          value?.isPartial ?? false
              ? t.consumption.partial
              : (value?.litersPer100km)
                  .toFormattedString(unit: t.unit.litersPer100km),
        ),
      ];

  return TVCard(
    title: (context) => t.dashboard.lastConsumptionInfo,
    content: ConstrainedBox(
      constraints: const BoxConstraints(minWidth: double.infinity),
      child: Selector(
        selector: (state) => state.lastConsumption,
        builder: (context, value) {
          final rows = rowsOf(value);
          final style = Theme.of(context).textTheme.displaySmall;

          // On one column, the icon replaces the label.
          Widget label(IconData icon, String label, {Widget? child}) => Row(
                spacing: wide ? AppConfig.spacing * 2 : AppConfig.spacing,
                children: [
                  Icon(
                    icon,
                    size: 18,
                    color: Theme.of(context).colorScheme.primary,
                    semanticLabel: child != null ? label : null,
                  ),
                  child ?? Text(label, style: style),
                ],
              );

          if (!wide) {
            return Column(
              spacing: AppConfig.spacing,
              children: [
                for (final (icon, name, text) in rows)
                  label(
                    icon,
                    name,
                    child: Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(text, style: style),
                      ),
                    ),
                  ),
              ],
            );
          }
          return IntrinsicHeight(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IntrinsicWidth(
                  child: Column(
                    spacing: AppConfig.spacing,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      for (final (icon, name, _) in rows) label(icon, name),
                    ],
                  ),
                ),
                IntrinsicWidth(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final (_, _, text) in rows) Text(text, style: style),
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

Widget buildInfoCard({required bool wide}) {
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

        final icon = Icon(
          Icons.warning_rounded,
          size: wide ? 48 : 32,
          color: textColor,
        );
        final text = Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                value == null
                    ? noValue
                    : '$prefix${value.toFormattedString(unit: t.unit.litersPer100km)}',
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      color: textColor,
                    ),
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
        );

        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: tileColor,
          ),
          child: wide
              ? Row(
                  spacing: AppConfig.spacing,
                  children: [icon, Expanded(child: text)],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [icon, text],
                ),
        );
      },
    ),
  );
}
