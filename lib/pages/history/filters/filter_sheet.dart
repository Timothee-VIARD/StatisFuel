import 'dart:math';

import 'package:flutter/material.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/region/app_formats.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/history/filters/filter_labels.dart';
import 'package:statisfuel/pages/history/filters/history_filter.dart';
import 'package:statisfuel/theme/accent_color.dart';
import 'package:statisfuel/theme/app_config.dart';
import 'package:statisfuel/utils/insets.dart';

/// Opens the filters of the history. Null when closed without applying.
///
/// [data]: every fill-up, to list the stations and the price ranges.
Future<HistoryFilter?> showHistoryFilterSheet(
  BuildContext context, {
  required HistoryFilter initial,
  bool showDates = true,
  required List<Consumption> data,
}) {
  return showModalBottomSheet<HistoryFilter>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (_) => _FilterSheet(
      initial: initial,
      showDates: showDates,
      data: data,
    ),
  );
}

/// Stations displayed before "show all".
const int _maxStations = 6;

class _FilterSheet extends StatefulWidget {
  final HistoryFilter initial;
  final bool showDates;
  final List<Consumption> data;

  const _FilterSheet({
    required this.initial,
    required this.showDates,
    required this.data,
  });

  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  late HistoryFilter _filter = widget.initial;
  bool _showAllStations = false;

  /// Number of fill-ups of each station, the most used first.
  late final List<MapEntry<String, int>> _stations = () {
    final counts = <String, int>{
      // Still listed when its last fill-up was deleted, to be unselected.
      for (final station in widget.initial.stations) station: 0,
    };
    for (final consumption in widget.data) {
      counts.update(
        stationOf(consumption),
        (count) => count + 1,
        ifAbsent: () => 1,
      );
    }
    return counts.entries.toList()
      ..sort((a, b) {
        final byCount = b.value.compareTo(a.value);
        return byCount != 0 ? byCount : a.key.compareTo(b.key);
      });
  }();

  void _update(HistoryFilter filter) => setState(() => _filter = filter);

  Future<void> _pickDates() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    DateTime earliest(DateTime a, DateTime b) => a.isBefore(b) ? a : b;
    DateTime latest(DateTime a, DateTime b) => a.isAfter(b) ? a : b;
    final dates = [
      today,
      ...widget.data.map((consumption) => consumption.date),
      if (_filter.from case final from?) from,
      if (_filter.to case final to?) to,
    ];
    final range = await showDateRangePicker(
      context: context,
      firstDate: dates.reduce(earliest),
      lastDate: dates.reduce(latest),
      initialDateRange: _filter.from != null && _filter.to != null
          ? DateTimeRange(start: _filter.from!, end: _filter.to!)
          : null,
    );
    if (range != null && mounted) {
      _update(_filter.copyWith(from: () => range.start, to: () => range.end));
    }
  }

  @override
  Widget build(BuildContext context) {
    final accent = accentColorOf(context);
    final count = widget.data.where(_filter.matches).length;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppConfig.padding * 3,
        0,
        AppConfig.padding * 3,
        bottomSpaceOf(context, AppConfig.padding * 2),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: AppConfig.spacing,
        children: [
          Flexible(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppConfig.spacing,
                children: [
                  if (widget.showDates) ...[
                    _title(t.consumption.date),
                    _buildDates(accent),
                  ],
                  _title(t.history.filters.station),
                  _buildStations(accent),
                  _PriceFilter(
                    title: t.dashboard.literPrice,
                    unit: AppFormats.pricePerLiter,
                    step: 0.01,
                    values: widget.data.map((c) => c.pricePerLiter),
                    selected: _filter.pricePerLiter,
                    onChanged: (range) =>
                        _update(_filter.copyWith(pricePerLiter: () => range)),
                  ),
                  _PriceFilter(
                    title: t.consumption.totalPrice,
                    unit: AppFormats.price,
                    step: 1,
                    values: widget.data.map((c) => c.totalPrice),
                    selected: _filter.totalPrice,
                    onChanged: (range) =>
                        _update(_filter.copyWith(totalPrice: () => range)),
                  ),
                ],
              ),
            ),
          ),
          Row(
            spacing: AppConfig.spacing,
            children: [
              TextButton(
                onPressed: _filter.isEmpty
                    ? null
                    : () => _update(const HistoryFilter()),
                child: Text(t.history.filters.reset),
              ),
              Expanded(
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: accent,
                    foregroundColor: Theme.of(context).colorScheme.onPrimary,
                  ),
                  onPressed: () => Navigator.of(context).pop(_filter),
                  child: Text(t.history.filters.apply(count: count)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _title(String text) => Padding(
        padding: const EdgeInsets.only(top: AppConfig.padding),
        child: Text(text, style: Theme.of(context).textTheme.displaySmall),
      );

  Widget _buildDates(Color accent) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: _pickDates,
            style: OutlinedButton.styleFrom(
              foregroundColor: accent,
              side: BorderSide(color: accent.withValues(alpha: 0.4)),
              alignment: Alignment.centerLeft,
            ),
            icon: const Icon(Icons.calendar_today, size: 18),
            label: Text(dateRangeLabel(_filter)),
          ),
        ),
        if (_filter.hasDates)
          IconButton(
            tooltip: t.history.filters.allDates,
            onPressed: () => _update(_filter.withoutDates),
            icon: const Icon(Icons.close),
          ),
      ],
    );
  }

  Widget _buildStations(Color accent) {
    final selected = _filter.stations;
    // The selected stations are always visible.
    final visible = [
      for (final (index, entry) in _stations.indexed)
        if (_showAllStations ||
            index < _maxStations ||
            selected.contains(entry.key))
          entry,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: AppConfig.spacing,
          children: [
            for (final MapEntry(key: station, value: count) in visible)
              FilterChip(
                label: Text(
                  '${stationLabel(station)} ($count)',
                  overflow: TextOverflow.ellipsis,
                ),
                selected: selected.contains(station),
                selectedColor: accent.withValues(alpha: 0.2),
                // The default text color is unreadable on this light color.
                labelStyle: TextStyle(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                checkmarkColor: accent,
                onSelected: (isSelected) => _update(
                  _filter.copyWith(
                    stations: isSelected
                        ? {...selected, station}
                        : selected.difference({station}),
                  ),
                ),
              ),
          ],
        ),
        if (visible.length < _stations.length)
          TextButton(
            onPressed: () => setState(() => _showAllStations = true),
            style: TextButton.styleFrom(foregroundColor: accent),
            child: Text(
              t.history.filters.showAllStations(count: _stations.length),
            ),
          ),
      ],
    );
  }
}

/// Range of prices; at both ends of the slider, there is no filter. Hidden
/// when every fill-up has the same price.
class _PriceFilter extends StatelessWidget {
  final String title;
  final String unit;
  final double step;
  final Iterable<double?> values;
  final PriceRange? selected;
  final ValueChanged<PriceRange?> onChanged;

  const _PriceFilter({
    required this.title,
    required this.unit,
    required this.step,
    required this.values,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final known = values.nonNulls.where((value) => value.isFinite).toList();
    if (known.isEmpty) {
      return const SizedBox.shrink();
    }
    // In number of steps, so that the bounds and the values are exact. The
    // epsilon absorbs the rounding errors (1.7 / 0.01 = 170.00000000000003).
    final first = (known.reduce(min) / step + 1e-6).floor();
    final last = (known.reduce(max) / step - 1e-6).ceil();
    if (last <= first) {
      return const SizedBox.shrink();
    }
    double valueOf(num steps) => steps.round() / (1 / step).round();
    int stepsOf(double value) => (value / step).round().clamp(first, last);

    final current = selected == null
        ? RangeValues(first.toDouble(), last.toDouble())
        : RangeValues(
            stepsOf(selected!.min).toDouble(),
            stepsOf(selected!.max).toDouble(),
          );
    final textTheme = Theme.of(context).textTheme;
    final accent = accentColorOf(context);

    return Padding(
      padding: const EdgeInsets.only(top: AppConfig.padding),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: textTheme.displaySmall),
              Text(
                priceRangeLabel(
                  (min: valueOf(current.start), max: valueOf(current.end)),
                  unit,
                ),
                style: textTheme.bodyMedium,
              ),
            ],
          ),
          RangeSlider(
            min: first.toDouble(),
            max: last.toDouble(),
            divisions: last - first,
            activeColor: accent,
            inactiveColor: accent.withValues(alpha: 0.2),
            values: current,
            onChanged: (range) => onChanged(
              range.start.round() == first && range.end.round() == last
                  ? null
                  : (min: valueOf(range.start), max: valueOf(range.end)),
            ),
          ),
        ],
      ),
    );
  }
}
