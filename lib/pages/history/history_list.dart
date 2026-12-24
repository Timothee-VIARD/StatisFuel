import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/pages/history/card.dart';
import 'package:statisfuel/pages/history/state/cubit.dart';
import 'package:statisfuel/theme/app_config.dart';

/// Scrollable cards of [consumptions], below an optional [header].
class HistoryList extends StatefulWidget {
  final List<Consumption> consumptions;
  final Widget? header;

  const HistoryList({super.key, required this.consumptions, this.header});

  @override
  State<HistoryList> createState() => _HistoryListState();
}

class _HistoryListState extends State<HistoryList> {
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<HistoryCubit>();
    final header = widget.header;
    final headerCount = header == null ? 0 : 1;
    return MediaQuery.removePadding(
      context: context,
      removeTop: true,
      child: RawScrollbar(
        controller: _scrollController,
        interactive: true,
        thumbVisibility: true,
        crossAxisMargin: -8,
        radius: const Radius.circular(8),
        child: RefreshIndicator(
          onRefresh: cubit.loadConsumptions,
          child: ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(),
            controller: _scrollController,
            // The last card does not touch the navigation bar.
            padding: const EdgeInsets.only(bottom: AppConfig.spacing * 2),
            separatorBuilder: (_, __) =>
                const SizedBox(height: AppConfig.spacing * 2),
            itemCount: widget.consumptions.length + headerCount,
            itemBuilder: (context, index) => index < headerCount
                ? header!
                : ConsumptionCard(
                    consumption: widget.consumptions[index - headerCount],
                    onSave: cubit.updateConsumption,
                    onDelete: cubit.deleteConsumption,
                  ),
          ),
        ),
      ),
    );
  }
}
