import 'dart:math';

import 'package:flutter/material.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/card.dart';
import 'package:statisfuel/global/region/app_formats.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/history/card.dart';
import 'package:statisfuel/pages/history/history_list.dart';
import 'package:statisfuel/pages/statistics/charts/chart_helpers.dart';
import 'package:statisfuel/theme/accent_color.dart';
import 'package:statisfuel/theme/app_config.dart';

/// One month of fill-ups: the days with a fill-up are marked, and the cards
/// of the month, or of the selected day, are below.
class HistoryCalendar extends StatefulWidget {
  /// The most recent first, not empty.
  final List<Consumption> consumptions;

  const HistoryCalendar({super.key, required this.consumptions});

  @override
  State<HistoryCalendar> createState() => _HistoryCalendarState();
}

class _HistoryCalendarState extends State<HistoryCalendar> {
  /// See [monthKeyOf]. Opens on the most recent fill-up.
  late int _month = monthKeyOf(widget.consumptions.first.date);

  /// Null: the whole month.
  int? _day;

  void _showMonth(int month) => setState(() {
        _month = month;
        _day = null;
      });

  @override
  Widget build(BuildContext context) {
    final ofMonth = [
      for (final consumption in widget.consumptions)
        if (monthKeyOf(consumption.date) == _month) consumption,
    ];
    final counts = <int, int>{};
    for (final consumption in ofMonth) {
      counts.update(
        consumption.date.day,
        (count) => count + 1,
        ifAbsent: () => 1,
      );
    }
    // The fill-ups of the selected day may have been moved or deleted.
    final day = counts.containsKey(_day) ? _day : null;
    final shown = day == null
        ? ofMonth
        : ofMonth.where((item) => item.date.day == day).toList();

    return HistoryList(
      consumptions: shown,
      header: TVCard(
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppConfig.spacing,
          children: [
            _buildMonthSelector(context),
            _MonthGrid(
              month: dateFromMonthKey(_month),
              counts: counts,
              selected: day,
              onSelected: (value) =>
                  setState(() => _day = value == day ? null : value),
            ),
            if (ofMonth.isEmpty)
              Text(
                t.history.calendar.empty,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              )
            else
              _buildTotals(shown),
          ],
        ),
      ),
    );
  }

  Widget _buildMonthSelector(BuildContext context) {
    final texts = MaterialLocalizations.of(context);
    final first = monthKeyOf(widget.consumptions.last.date);
    final last = max(
      monthKeyOf(widget.consumptions.first.date),
      monthKeyOf(DateTime.now()),
    );
    return Row(
      children: [
        IconButton(
          tooltip: texts.previousMonthTooltip,
          onPressed: _month > first ? () => _showMonth(_month - 1) : null,
          icon: const Icon(Icons.chevron_left),
        ),
        Expanded(
          child: Text(
            monthYearLabel(context, dateFromMonthKey(_month)),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.displayMedium,
          ),
        ),
        IconButton(
          tooltip: texts.nextMonthTooltip,
          onPressed: _month < last ? () => _showMonth(_month + 1) : null,
          icon: const Icon(Icons.chevron_right),
        ),
      ],
    );
  }

  /// Totals of the cards below; the unknown values are ignored.
  Widget _buildTotals(List<Consumption> shown) {
    double sum(double? Function(Consumption item) valueOf) =>
        shown.fold(0, (total, item) => total + (valueOf(item) ?? 0));
    return FillUpValues([
      (
        Icons.local_gas_station_outlined,
        t.dashboard.fillUps,
        '${shown.length}',
      ),
      (
        Icons.payments_outlined,
        t.dashboard.expense,
        AppFormats.withUnit(
          AppFormats.number('#,##0.00').format(sum((item) => item.totalPrice)),
          AppFormats.price,
        ),
      ),
      (
        Icons.route_outlined,
        t.consumption.distance,
        AppFormats.withUnit(
          AppFormats.number('#,##0.#').format(sum((item) => item.distance)),
          t.unit.distance,
        ),
      ),
    ]);
  }
}

/// Days of [month], in weeks starting on the first day of the language.
class _MonthGrid extends StatelessWidget {
  final DateTime month;

  /// Number of fill-ups of the days that have some.
  final Map<int, int> counts;
  final int? selected;
  final ValueChanged<int> onSelected;

  const _MonthGrid({
    required this.month,
    required this.counts,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final texts = MaterialLocalizations.of(context);
    // 0 is Sunday, here and in [MaterialLocalizations].
    final firstWeekday = texts.firstDayOfWeekIndex;
    final offset = (month.weekday - firstWeekday) % 7;
    final dayCount = DateTime(month.year, month.month + 1, 0).day;
    final weekCount = ((offset + dayCount) / 7).ceil();
    final muted =
        Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6);

    return Column(
      children: [
        Row(
          children: [
            for (var i = 0; i < 7; i++)
              Expanded(
                child: Text(
                  texts.narrowWeekdays[(firstWeekday + i) % 7],
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: muted),
                ),
              ),
          ],
        ),
        const SizedBox(height: AppConfig.spacing / 2),
        for (var week = 0; week < weekCount; week++)
          Row(
            children: [
              for (var i = 0; i < 7; i++)
                Expanded(
                  child: switch (week * 7 + i - offset + 1) {
                    final day when day >= 1 && day <= dayCount =>
                      _buildDay(context, day),
                    _ => const SizedBox.shrink(),
                  },
                ),
            ],
          ),
      ],
    );
  }

  Widget _buildDay(BuildContext context, int day) {
    final count = counts[day] ?? 0;
    final isSelected = day == selected;
    final date = DateTime(month.year, month.month, day);
    final isToday = DateUtils.isSameDay(date, DateTime.now());
    final accent = accentColorOf(context);
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final color = isSelected
        ? Theme.of(context).colorScheme.onPrimary
        : count > 0
            ? accent
            : onSurface.withValues(alpha: 0.7);

    return Semantics(
      button: count > 0,
      selected: isSelected,
      label: '${fullDateLabel(context, date)}, ${t.dashboard.fillUps} : $count',
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: count > 0 ? () => onSelected(day) : null,
        child: SizedBox(
          height: 42,
          child: Center(
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected
                    ? accent
                    : accent.withValues(alpha: count > 0 ? 0.15 : 0),
                border: isToday ? Border.all(color: accent) : null,
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Text(
                    '$day',
                    // The circle has a fixed size.
                    textScaler: TextScaler.noScaling,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight:
                          count > 0 ? FontWeight.bold : FontWeight.normal,
                      color: color,
                    ),
                  ),
                  // Several fill-ups on the same day.
                  if (count > 1)
                    Positioned(
                      bottom: 4,
                      child: Row(
                        spacing: 2,
                        children: [
                          for (var i = 0; i < min(count, 3); i++)
                            Container(
                              width: 4,
                              height: 4,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: color,
                              ),
                            ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
