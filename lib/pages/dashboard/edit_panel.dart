import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:statisfuel/global/period/period_selector.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/dashboard/state/cubit.dart';
import 'package:statisfuel/pages/dashboard/state/state.dart';
import 'package:statisfuel/theme/accent_color.dart';
import 'package:statisfuel/theme/app_config.dart';

/// Panel shown at the top of the dashboard in edit mode (opened by a long
/// press on a metric). For now it only allows choosing the period of the
/// metrics; the layout of the cards will be editable here later.
class DashboardEditPanel extends StatefulWidget {
  const DashboardEditPanel({super.key});

  @override
  State<DashboardEditPanel> createState() => _DashboardEditPanelState();
}

class _DashboardEditPanelState extends State<DashboardEditPanel> {
  final _panelKey = GlobalKey();

  /// The long press may happen on a card far below: the panel is scrolled
  /// into view once it is displayed.
  void _revealPanel() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final panelContext = _panelKey.currentContext;
      if (panelContext != null && panelContext.mounted) {
        Scrollable.ensureVisible(
          panelContext,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DashboardCubit, DashboardState>(
      listenWhen: (previous, current) =>
          !previous.isEditing && current.isEditing,
      listener: (context, state) => _revealPanel(),
      buildWhen: (previous, current) =>
          previous.isEditing != current.isEditing ||
          previous.period != current.period,
      builder: (context, state) => AnimatedSize(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        alignment: Alignment.topCenter,
        child: state.isEditing
            ? Padding(
                padding: const EdgeInsets.only(top: AppConfig.spacing * 2),
                child: _buildPanel(context, state),
              )
            : _buildPeriodLabel(context, state),
      ),
    );
  }

  /// Outside the edit mode, a discreet reminder of the period of the metrics
  /// under the dashboard title (e.g. "Sur 3 mois").
  Widget _buildPeriodLabel(BuildContext context, DashboardState state) {
    final label = state.period.rangeLabel;
    return SizedBox(
      width: double.infinity,
      child: Text(
        label.isEmpty ? label : label[0].toUpperCase() + label.substring(1),
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context)
                  .colorScheme
                  .onSurface
                  .withValues(alpha: 0.6),
            ),
      ),
    );
  }

  Widget _buildPanel(BuildContext context, DashboardState state) {
    final accent = accentColorOf(context);
    final cubit = context.read<DashboardCubit>();

    return Container(
      key: _panelKey,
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
                  t.dashboard.edit.title,
                  style: Theme.of(context).textTheme.displaySmall,
                ),
              ),
              TextButton(
                onPressed: cubit.stopEditing,
                style: TextButton.styleFrom(foregroundColor: accent),
                child: Text(
                  t.dashboard.edit.done,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(
              right: AppConfig.padding,
              bottom: AppConfig.padding / 2,
            ),
            child: Text(
              t.dashboard.edit.period,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: AppConfig.padding),
            child: PeriodSelector(
              selected: state.period,
              onChanged: cubit.setPeriod,
            ),
          ),
        ],
      ),
    );
  }
}
