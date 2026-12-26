import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/card.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/statistics/cards/best_worst_fill_up_card.dart';
import 'package:statisfuel/pages/statistics/charts/default_charts.dart';
import 'package:statisfuel/pages/statistics/charts/stat_chart.dart';
import 'package:statisfuel/pages/statistics/stations/station_map.dart';
import 'package:statisfuel/pages/statistics/statistics_edit_list.dart';
import 'package:statisfuel/pages/statistics/statistics_page.dart';
import 'package:statisfuel/repositories/consumption/implementation.dart';
import 'package:statisfuel/theme/theme_builder.dart';

class _FakeRepository implements ConsumptionRepository {
  @override
  Future<List<Consumption>> getConsumptions() async => [
        for (var i = 1; i <= 4; i++)
          Consumption(
            date: DateTime.now().subtract(Duration(days: 20 * i)),
            totalPrice: 60,
            pricePerLiter: 1.7,
            liters: 35.0 + i,
            distance: 600,
            location: Location(latitude: 48.8 + i / 100, longitude: 2.35),
          ),
      ];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

const _card = 'bestWorstFillUp';
const _map = 'stationsMap';
const _ranking = 'stationsRanking';
const _month = 'monthlyComparison';
const _cards = [_card, _map, _ranking, _month];
const _consumption = 'default_consumption';
const _expenses = 'default_expenses';
const _price = 'default_price_per_liter';
const _cost = 'default_cost_per_km';

/// On the first launch.
const _defaults = [_consumption, _expenses, _price, _cost, ..._cards];

void main() {
  setUp(() async {
    await initializeDateFormatting('fr');
    await initializeDateFormatting('fr_FR');
    SharedPreferences.setMockInitialValues({});
    GetIt.I.registerSingleton<ConsumptionRepository>(_FakeRepository());
  });
  tearDown(GetIt.I.reset);

  Future<void> pumpPage(WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 3200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          theme: ThemeBuilder.getLightTheme(),
          // In a page view, as in the app.
          home: Scaffold(body: PageView(children: const [StatisticsPage()])),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> openEditMode(WidgetTester tester) async {
    // On the title of the tile, not on the plot.
    await tester.longPressAt(
      tester.getTopLeft(find.byType(TVCard).last) + const Offset(20, 20),
    );
    await tester.pumpAndSettle();
  }

  Future<void> dragHandle(WidgetTester tester, int index, double dy) async {
    final gesture = await tester.startGesture(
      tester.getCenter(find.byIcon(Icons.drag_handle).at(index)),
    );
    for (var i = 0; i < 10; i++) {
      await gesture.moveBy(Offset(0, dy / 10));
      await tester.pump(const Duration(milliseconds: 50));
    }
    await gesture.up();
    await tester.pumpAndSettle();
  }

  List<String> displayed(WidgetTester tester) => tester
      .widgetList<StatChart>(find.byType(StatChart))
      .map((chart) => chart.config.id)
      .toList();

  Future<List<String>> saved() async {
    final preferences = await SharedPreferences.getInstance();
    return [
      for (final chart
          in jsonDecode(preferences.getString('statistics_tiles')!) as List)
        ((chart as Map)['card'] ?? chart['id']) as String,
    ];
  }

  testWidgets('moves a chart down then up, and saves the order',
      (tester) async {
    await pumpPage(tester);
    expect(displayed(tester), [_consumption, _expenses, _price, _cost]);

    await openEditMode(tester);
    expect(find.byType(StatChart), findsNothing);

    await dragHandle(tester, 0, 130);
    expect(
      await saved(),
      [_expenses, _price, _consumption, _cost, ..._cards],
    );

    await dragHandle(tester, 3, -270);
    const expected = [_cost, _expenses, _price, _consumption];
    expect(
      await saved(),
      [...expected, ..._cards],
    );

    await tester.tap(find.text(t.statistics.edit.done));
    await tester.pumpAndSettle();
    expect(displayed(tester), expected);

    // Same order when the page is opened again.
    await tester.pumpWidget(const SizedBox());
    await pumpPage(tester);
    expect(displayed(tester), expected);
  });

  testWidgets('opens with a long press, closes with the back gesture',
      (tester) async {
    await pumpPage(tester);
    await tester.longPress(find.text(t.statistics.expensesChart.title));
    await tester.pumpAndSettle();
    expect(find.byType(StatisticsEditList), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(StatisticsEditList), findsNothing);
    expect(find.byType(StatChart), findsNWidgets(4));
  });

  testWidgets('edits, deletes and adds a chart in the edit mode',
      (tester) async {
    await pumpPage(tester);
    await openEditMode(tester);

    await tester.tap(find.byIcon(Icons.edit_outlined).first);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Nouveau nom');
    await tester.tap(find.text(t.statistics.chart.save));
    await tester.pumpAndSettle();
    expect(find.text('Nouveau nom'), findsOneWidget);
    expect(
      await saved(),
      _defaults,
    );

    // The cards are deleted without confirmation.
    for (var i = 0; i < _cards.length; i++) {
      await tester.tap(find.byIcon(Icons.delete_outline).last);
      await tester.pumpAndSettle();
    }
    expect(await saved(), [_consumption, _expenses, _price, _cost]);

    for (final remaining in [3, 2, 1, 0]) {
      await tester.tap(find.byIcon(Icons.delete_outline).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.global.delete));
      await tester.pumpAndSettle();
      expect(await saved(), hasLength(remaining));
    }
    expect(find.text(t.statistics.chart.noCharts), findsOneWidget);

    await tester.tap(find.text(t.statistics.chart.add));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Ajout');
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.statistics.chart.save));
    await tester.pumpAndSettle();
    expect(await saved(), hasLength(1));
    expect(find.byType(StatisticsEditList), findsOneWidget);

    // The deleted card is added back, at the end.
    await tester.tap(find.text(t.statistics.bestWorstFillUp.title));
    await tester.pumpAndSettle();
    expect((await saved()).last, _card);
    await tester.tap(find.text(t.statistics.edit.done));
    await tester.pumpAndSettle();
    expect(find.byType(BestWorstFillUpCard), findsOneWidget);
  });

  testWidgets('charts can only be changed in the edit mode', (tester) async {
    await pumpPage(tester);
    expect(find.byIcon(Icons.more_vert), findsNothing);
    expect(find.text(t.statistics.chart.add), findsNothing);

    await openEditMode(tester);
    await tester.tap(find.byIcon(Icons.more_vert));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.global.tiles.deleteAll));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.global.deleteAll));
    await tester.pumpAndSettle();
    expect(await saved(), isEmpty);

    // Without any chart, a button opens the edit mode.
    await tester.tap(find.text(t.statistics.edit.done));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.statistics.edit.title));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.more_vert));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.global.tiles.restoreDefaults));
    await tester.pumpAndSettle();
    expect(
      await saved(),
      _defaults,
    );
  });

  testWidgets('keeps the charts saved by the previous version', (tester) async {
    final charts = [defaultCharts()[2], defaultCharts()[0]];
    SharedPreferences.setMockInitialValues({
      'statistics_charts':
          jsonEncode([for (final chart in charts) chart.toJson()]),
    });
    await pumpPage(tester);
    expect(displayed(tester), [_price, _consumption]);
    expect(await saved(), [..._cards, _price, _consumption]);
  });

  // Plots: lines (0) and bars (1).
  for (final index in [0, 1]) {
    testWidgets('a long press on plot $index does not open the edit mode',
        (tester) async {
      await pumpPage(tester);
      final plot = tester.getRect(
        find.descendant(
          of: find.byType(StatChart).at(index),
          matching: find.byType(AspectRatio),
        ),
      );
      // On the plot, then on the labels of both axes.
      for (final position in [
        plot.center,
        plot.centerLeft + const Offset(10, 0),
        plot.bottomCenter - const Offset(0, 5),
      ]) {
        await tester.longPressAt(position);
        await tester.pumpAndSettle();
        expect(find.byType(StatisticsEditList), findsNothing);
      }
    });
  }

  for (final card in [BestWorstFillUpCard, StationMap]) {
    testWidgets('a long press on $card opens the edit mode', (tester) async {
      await pumpPage(tester);
      await tester.longPress(find.byType(card));
      await tester.pumpAndSettle();
      expect(find.byType(StatisticsEditList), findsOneWidget);
    });
  }
}
