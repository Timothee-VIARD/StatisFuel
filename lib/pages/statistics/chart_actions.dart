import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/statistics/charts/chart_config.dart';
import 'package:statisfuel/pages/statistics/charts/chart_editor.dart';
import 'package:statisfuel/pages/statistics/state/cubit.dart';
import 'package:statisfuel/theme/accent_color.dart';

/// Actions on the charts, available in the edit mode of the statistics page.

/// Opens the chart editor to edit [initial], or to create a chart (null).
Future<void> openChartEditor(
  BuildContext context, {
  ChartConfig? initial,
}) async {
  final cubit = context.read<StatisticsCubit>();
  final now = DateTime.now();
  final from = cubit.state.period.startDate(now);
  final chart = await showChartEditor(
    context,
    initial: initial,
    data: cubit.state.consumptions,
    from: from,
    to: from != null ? now : null,
  );
  if (chart != null) {
    await cubit.saveChart(chart);
  }
}

/// Deletes [chart] after confirmation.
Future<void> confirmDeleteChart(BuildContext context, ChartConfig chart) async {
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
    await cubit.deleteTile(chart.id);
  }
}

/// Opens the chart editor to create a new chart.
class AddChartButton extends StatelessWidget {
  const AddChartButton({super.key});

  @override
  Widget build(BuildContext context) {
    final accent = accentColorOf(context);
    return OutlinedButton.icon(
      onPressed: () => openChartEditor(context),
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
