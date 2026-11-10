import 'package:statisfuel/i18n/strings.g.dart';

/// Time range of the dashboard metrics and of the statistics charts.
enum Period {
  threeMonths(3),
  sixMonths(6),
  oneYear(12),
  all(null);

  final int? months;

  const Period(this.months);

  /// Short label, e.g. "3 mois" or "Tout".
  String get label => switch (this) {
        Period.threeMonths => t.period.threeMonths,
        Period.sixMonths => t.period.sixMonths,
        Period.oneYear => t.period.oneYear,
        Period.all => t.period.all,
      };

  /// Label used in a sentence, e.g. "sur 3 mois" or "depuis le début".
  String get rangeLabel => switch (this) {
        Period.threeMonths => t.period.range.threeMonths,
        Period.sixMonths => t.period.range.sixMonths,
        Period.oneYear => t.period.range.oneYear,
        Period.all => t.period.range.all,
      };

  /// Start of the period: [now] minus the period duration (same day), or
  /// null for [all]. The day is clamped to the end of shorter months.
  DateTime? startDate(DateTime now) {
    if (months == null) {
      return null;
    }
    final lastDayOfMonth = DateTime(now.year, now.month - months! + 1, 0).day;
    return DateTime(
      now.year,
      now.month - months!,
      now.day > lastDayOfMonth ? lastDayOfMonth : now.day,
    );
  }
}
