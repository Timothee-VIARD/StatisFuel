import 'package:flutter/material.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/statistics/charts/chart_config.dart';
import 'package:statisfuel/pages/statistics/charts/default_charts.dart';

/// Cards of the statistics page that are not charts. Each one is displayed at
/// most once. The names are saved: renaming one removes it for the users.
enum StatisticsCardType {
  bestWorstFillUp(Icons.swap_vert),
  stationsMap(Icons.map_outlined),
  stationsRanking(Icons.leaderboard_outlined),
  monthlyComparison(Icons.calendar_month_outlined);

  final IconData icon;

  const StatisticsCardType(this.icon);

  String get title => switch (this) {
        bestWorstFillUp => t.statistics.bestWorstFillUp.title,
        stationsMap => t.statistics.stationsMap.title,
        stationsRanking => t.statistics.stationsRanking.title,
        monthlyComparison => t.statistics.monthlyComparison.title,
      };
}

/// An item of the statistics page: a chart or a card. They share one list, so
/// that they can be mixed in any order.
@immutable
sealed class StatisticsTile {
  const StatisticsTile();

  String get id;
  String get title;
  IconData get icon;
  Map<String, dynamic> toJson();

  /// Null when the saved data is not usable (e.g. unknown card).
  static StatisticsTile? fromJson(Map<String, dynamic> json) {
    if (json.containsKey('card')) {
      final type = StatisticsCardType.values
          .where((type) => type.name == json['card'])
          .firstOrNull;
      return type == null ? null : CardTile(type);
    }
    final chart = ChartConfig.fromJson(json);
    return chart == null ? null : ChartTile(localizeDefaultTexts(chart));
  }
}

class ChartTile extends StatisticsTile {
  final ChartConfig chart;

  const ChartTile(this.chart);

  @override
  String get id => chart.id;

  @override
  String get title => chart.title;

  @override
  IconData get icon => chart.hasBars ? Icons.bar_chart : Icons.show_chart;

  @override
  Map<String, dynamic> toJson() => chart.toJson();
}

class CardTile extends StatisticsTile {
  final StatisticsCardType type;

  const CardTile(this.type);

  @override
  String get id => 'card_${type.name}';

  @override
  String get title => type.title;

  @override
  IconData get icon => type.icon;

  @override
  Map<String, dynamic> toJson() => {'card': type.name};
}

/// Tiles of the first launch, and of "restore the default tiles".
List<StatisticsTile> defaultTiles() => [
      ...defaultCharts().map(ChartTile.new),
      ...StatisticsCardType.values.map(CardTile.new),
    ];
