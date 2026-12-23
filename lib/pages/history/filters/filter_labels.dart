import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/history/filters/history_filter.dart';
import 'package:statisfuel/utils/date.dart';
import 'package:statisfuel/utils/num.dart';

/// Texts describing the filters, shared by the filter sheet and the chips of
/// the history page.

String stationLabel(String station) =>
    station.isEmpty ? t.global.forms.notSpecified : station;

String dateRangeLabel(HistoryFilter filter) => filter.hasDates
    ? '${filter.from.toFormattedString()} – ${filter.to.toFormattedString()}'
    : t.history.filters.allDates;

String priceRangeLabel(PriceRange range, String unit) =>
    '${range.min.toFormattedString()} – '
    '${range.max.toFormattedString(unit: unit)}';
