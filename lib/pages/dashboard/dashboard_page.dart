import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:statisfuel/global/edit_menu.dart';
import 'package:statisfuel/global/load_error.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/dashboard/cards/dashboard_card.dart';
import 'package:statisfuel/pages/dashboard/cards/dashboard_card_builders.dart';
import 'package:statisfuel/pages/dashboard/cards/dashboard_edit_grid.dart';
import 'package:statisfuel/pages/dashboard/edit_panel.dart';
import 'package:statisfuel/pages/dashboard/state/cubit.dart';
import 'package:statisfuel/pages/dashboard/state/state.dart';
import 'package:statisfuel/pages/dashboard/stats_card.dart';
import 'package:statisfuel/pages/dashboard/welcome_view.dart';
import 'package:statisfuel/repositories/consumption/implementation.dart';
import 'package:statisfuel/theme/app_config.dart';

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
    final (cards, cardsLoaded, isEditing, hasLoadError) = context.select(
      (DashboardCubit cubit) => (
        cubit.state.cards,
        cubit.state.cardsLoaded,
        cubit.state.isEditing,
        cubit.state.hasLoadError,
      ),
    );
    final (isLoading, hasNoFillUp) = context.select(
      (DashboardCubit cubit) =>
          (cubit.state.isLoading, cubit.state.hasNoFillUp),
    );
    if (hasNoFillUp) {
      return const SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: AppConfig.padding * 3),
        child: WelcomeView(),
      );
    }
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
                Stack(
                  alignment: Alignment.center,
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
                    if (isEditing)
                      Align(
                        alignment: Alignment.centerRight,
                        child: EditMenu(
                          onRestoreDefaults:
                              context.read<DashboardCubit>().restoreDefaultCards,
                          onDeleteAll:
                              context.read<DashboardCubit>().removeAllCards,
                          deleteAllConfirm: t.dashboard.edit.deleteAllConfirm,
                        ),
                      ),
                  ],
                ),
                const DashboardEditPanel(),
              ],
            ),
            if (isEditing)
              DashboardEditGrid(cards: cards)
            else if (hasLoadError)
              // The metrics would be missing, or out of date.
              LoadError(onRetry: context.read<DashboardCubit>().getStats)
            // Not before knowing if the welcome message replaces them.
            else if (!isLoading) ...[
              if (cards.isEmpty && cardsLoaded) _buildEmptyMessage(context),
              for (final row in dashboardRows(cards)) _buildRow(context, row),
            ],
          ],
        ),
      ),
    );
  }

  /// The cards of a row have the same height. A narrow card alone leaves the
  /// second column empty.
  Widget _buildRow(BuildContext context, List<DashboardCard> row) {
    Widget build(DashboardCard card) => DashboardEditTrigger(
          key: ValueKey(card.type),
          child: buildDashboardCard(context, card),
        );
    if (row.first.wide) {
      return build(row.first);
    }
    return IntrinsicHeight(
      child: Row(
        spacing: AppConfig.spacing * 2,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: build(row.first)),
          Expanded(
            child: row.length > 1 ? build(row.last) : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  /// Without any card to long press, a button opens the edit mode.
  Widget _buildEmptyMessage(BuildContext context) {
    return Column(
      spacing: AppConfig.spacing,
      children: [
        Text(
          t.dashboard.edit.empty,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        OutlinedButton(
          onPressed: context.read<DashboardCubit>().startEditing,
          child: Text(t.dashboard.edit.title),
        ),
      ],
    );
  }
}
