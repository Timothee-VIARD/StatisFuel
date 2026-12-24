import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:statisfuel/global/available_tile.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/statistics/chart_actions.dart';
import 'package:statisfuel/pages/statistics/state/cubit.dart';
import 'package:statisfuel/pages/statistics/statistics_tile.dart';
import 'package:statisfuel/theme/accent_color.dart';
import 'package:statisfuel/theme/app_config.dart';

/// Edit mode of the statistics page: the tiles are reduced to their title,
/// to be reordered by drag and drop, edited, deleted or added. Every change is
/// saved immediately.
class StatisticsEditList extends StatelessWidget {
  final List<StatisticsTile> tiles;
  final EdgeInsets padding;

  /// Title of the page, scrolled with the list.
  final Widget title;

  const StatisticsEditList({
    super.key,
    required this.tiles,
    required this.padding,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<StatisticsCubit>();
    final ids = tiles.map((tile) => tile.id).toSet();
    final availableCards = [
      for (final type in StatisticsCardType.values)
        if (!ids.contains(CardTile(type).id)) type,
    ];
    return ReorderableListView.builder(
      padding: padding,
      buildDefaultDragHandles: false,
      header: Column(
        children: [
          title,
          const SizedBox(height: AppConfig.spacing * 2),
          _buildPanel(context, cubit),
          const SizedBox(height: AppConfig.spacing * 2),
        ],
      ),
      footer: Column(
        children: [
          if (tiles.isEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: AppConfig.padding * 2),
              child: Text(
                t.statistics.chart.noCharts,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          const AddChartButton(),
          for (final type in availableCards)
            Padding(
              padding: const EdgeInsets.only(top: AppConfig.spacing),
              child: AvailableTile(
                icon: type.icon,
                title: type.title,
                onAdd: () => cubit.addCard(type),
              ),
            ),
        ],
      ),
      // The default decoration is a rectangle wider than the rounded tile.
      proxyDecorator: (child, index, animation) => Material(
        type: MaterialType.transparency,
        child: child,
      ),
      itemCount: tiles.length,
      onReorder: cubit.moveTile,
      itemBuilder: (context, index) => _EditTile(
        key: ValueKey(tiles[index].id),
        tile: tiles[index],
        index: index,
      ),
    );
  }

  Widget _buildPanel(BuildContext context, StatisticsCubit cubit) {
    final accent = accentColorOf(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        AppConfig.padding * 1.5,
        AppConfig.padding / 2,
        AppConfig.padding / 2,
        AppConfig.padding * 1.5,
      ),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        border: Border.all(color: accent.withValues(alpha: 0.35)),
        color: accent.withValues(alpha: 0.05),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  t.statistics.edit.title,
                  style: Theme.of(context).textTheme.displaySmall,
                ),
              ),
              TextButton(
                onPressed: cubit.stopEditing,
                style: TextButton.styleFrom(foregroundColor: accent),
                child: Text(
                  t.statistics.edit.done,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          Text(
            t.statistics.edit.hint,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}

/// Dragged immediately from its handle, or after a long press anywhere else.
class _EditTile extends StatelessWidget {
  final StatisticsTile tile;
  final int index;

  const _EditTile({super.key, required this.tile, required this.index});

  @override
  Widget build(BuildContext context) {
    final tile = this.tile;
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppConfig.spacing),
      child: ReorderableDelayedDragStartListener(
        index: index,
        child: Container(
          decoration: BoxDecoration(
            color: scheme.surfaceContainerLow,
            borderRadius: const BorderRadius.all(Radius.circular(12)),
            border: Border.all(color: scheme.onSurface.withValues(alpha: 0.12)),
          ),
          padding: const EdgeInsets.only(left: AppConfig.padding * 1.5),
          child: Row(
            children: [
              Icon(
                tile.icon,
                size: 20,
                color: accentColorOf(context),
              ),
              const SizedBox(width: AppConfig.spacing * 1.5),
              Expanded(
                child: Text(
                  tile.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
              if (tile case ChartTile(:final chart))
                IconButton(
                  onPressed: () => openChartEditor(context, initial: chart),
                  tooltip: t.statistics.chart.edit,
                  visualDensity: VisualDensity.compact,
                  icon: const Icon(Icons.edit_outlined, size: 20),
                ),
              IconButton(
                onPressed: () => switch (tile) {
                  ChartTile(:final chart) => confirmDeleteChart(context, chart),
                  // No confirmation: the card can be added back below.
                  CardTile(:final id) =>
                    context.read<StatisticsCubit>().deleteTile(id),
                },
                tooltip: t.global.delete,
                visualDensity: VisualDensity.compact,
                icon: const Icon(Icons.delete_outline, size: 20),
              ),
              ReorderableDragStartListener(
                index: index,
                child: const SizedBox.square(
                  dimension: 48,
                  child: Icon(Icons.drag_handle),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
