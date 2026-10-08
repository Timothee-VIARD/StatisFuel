import 'package:statisfuel/i18n/strings.g.dart';

/// Time range displayed by the statistics charts.
enum StatisticsPeriod {
  threeMonths(3),
  sixMonths(6),
  oneYear(12),
  all(null);

  final int? months;

  const StatisticsPeriod(this.months);

  String get label => switch (this) {
        StatisticsPeriod.threeMonths => t.statistics.period.threeMonths,
        StatisticsPeriod.sixMonths => t.statistics.period.sixMonths,
        StatisticsPeriod.oneYear => t.statistics.period.oneYear,
        StatisticsPeriod.all => t.statistics.period.all,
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
