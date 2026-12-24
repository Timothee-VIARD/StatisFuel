import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:statisfuel/global/region/app_formats.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/history/filters/filter_labels.dart';
import 'package:statisfuel/pages/history/filters/filter_sheet.dart';
import 'package:statisfuel/pages/history/filters/history_filter.dart';
import 'package:statisfuel/pages/history/state/cubit.dart';
import 'package:statisfuel/pages/history/state/state.dart';
import 'package:statisfuel/theme/accent_color.dart';
import 'package:statisfuel/theme/app_config.dart';

/// Opens the filters; a badge shows how many are in use.
class HistoryFilterButton extends StatelessWidget {
  const HistoryFilterButton({super.key});

  @override
  Widget build(BuildContext context) {
    final count = context.select<HistoryCubit, int>(
      (cubit) => cubit.state.activeFilter.count,
    );
    return IconButton(
      tooltip: t.history.filters.title,
      onPressed: () async {
        final cubit = context.read<HistoryCubit>();
        final filter = await showHistoryFilterSheet(
          context,
          initial: cubit.state.activeFilter,
          showDates: !cubit.state.isCalendar,
          data: cubit.state.consumptions,
        );
        if (filter != null) {
          cubit.setFilter(filter);
        }
      },
      icon: Badge(
        isLabelVisible: count > 0,
        backgroundColor: accentColorOf(context),
        label: Text('$count'),
        child: const Icon(Icons.filter_list),
      ),
    );
  }
}

/// Filters in use, each one removable, with the number of results. Takes no
/// space without any filter.
class HistoryActiveFilters extends StatelessWidget {
  const HistoryActiveFilters({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HistoryCubit, HistoryState>(
      builder: (context, state) {
        final filter = state.activeFilter;
        if (filter.isEmpty) {
          return const SizedBox.shrink();
        }
        final cubit = context.read<HistoryCubit>();
        final chips = <(String, HistoryFilter)>[
          if (filter.hasDates)
            (
              dateRangeLabel(filter),
              filter.withoutDates,
            ),
          for (final station in filter.stations)
            (
              stationLabel(station),
              filter.copyWith(
                stations: filter.stations.difference({station}),
              ),
            ),
          if (filter.pricePerLiter case final range?)
            (
              priceRangeLabel(range, AppFormats.pricePerLiter),
              filter.copyWith(pricePerLiter: () => null),
            ),
          if (filter.totalPrice case final range?)
            (
              priceRangeLabel(range, AppFormats.price),
              filter.copyWith(totalPrice: () => null),
            ),
        ];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: chips.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(width: AppConfig.spacing),
                itemBuilder: (_, index) {
                  final (label, without) = chips[index];
                  return InputChip(
                    label: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 200),
                      child: Text(label, overflow: TextOverflow.ellipsis),
                    ),
                    visualDensity: VisualDensity.compact,
                    onDeleted: () => cubit.setFilter(without),
                  );
                },
              ),
            ),
            Text(
              t.history.filters.results(
                count: state.filteredConsumptions.length,
                total: state.consumptions.length,
              ),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        );
      },
    );
  }
}
