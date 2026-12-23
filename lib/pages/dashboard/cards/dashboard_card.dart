import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:statisfuel/i18n/strings.g.dart';

/// Every card that can be displayed on the dashboard, in the default order.
/// The names are saved: renaming one resets it for the users.
enum DashboardCardType {
  trend(Icons.insights, wide: true),
  averageConsumption(Icons.speed),
  averageCostPerKm(Icons.trending_flat),
  addConsumption(Icons.add, wide: true),
  lastConsumption(Icons.receipt_long, wide: true),
  averageDistance(Icons.route, wide: true),
  totalDistance(Icons.directions_car),
  totalCost(Icons.payments_outlined),
  fillUps(Icons.local_gas_station, wide: true);

  final IconData icon;

  /// Default size, see [DashboardCard.wide].
  final bool wide;

  const DashboardCardType(this.icon, {this.wide = false});

  String get title => switch (this) {
        trend => t.dashboard.info,
        averageConsumption => t.dashboard.averageConsumption,
        averageCostPerKm => t.dashboard.averageCostPerKm,
        addConsumption => t.dashboard.quickAction,
        lastConsumption => t.dashboard.lastConsumptionInfo,
        averageDistance => t.dashboard.averageDistanceBetweenFillUps,
        totalDistance => t.dashboard.distanceDriven,
        totalCost => t.dashboard.expense,
        fillUps => t.dashboard.fillUps,
      };
}

/// A card displayed on the dashboard, with its size.
class DashboardCard extends Equatable {
  final DashboardCardType type;

  /// Takes the two columns of the dashboard instead of one.
  final bool wide;

  const DashboardCard(this.type, {required this.wide});

  DashboardCard.withDefaultSize(this.type) : wide = type.wide;

  Map<String, dynamic> toJson() => {'type': type.name, 'wide': wide};

  /// Null when the type is unknown.
  static DashboardCard? fromJson(Map<String, dynamic> json) {
    final type = DashboardCardType.values
        .where((type) => type.name == json['type'])
        .firstOrNull;
    return type == null
        ? null
        : DashboardCard(type, wide: json['wide'] as bool? ?? type.wide);
  }

  @override
  List<Object?> get props => [type, wide];
}

List<DashboardCard> defaultDashboardCards() =>
    DashboardCardType.values.map(DashboardCard.withDefaultSize).toList();

/// Splits [cards] into the rows of the dashboard: a wide card alone, or up
/// to two consecutive narrow cards.
List<List<DashboardCard>> dashboardRows(List<DashboardCard> cards) {
  final rows = <List<DashboardCard>>[];
  for (final card in cards) {
    final last = rows.lastOrNull;
    if (!card.wide && last != null && last.length == 1 && !last.single.wide) {
      last.add(card);
    } else {
      rows.add([card]);
    }
  }
  return rows;
}
