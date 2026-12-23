import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/card.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/dashboard/cards/dashboard_card.dart';
import 'package:statisfuel/pages/dashboard/cards/dashboard_edit_grid.dart';
import 'package:statisfuel/pages/dashboard/dashboard_page.dart';
import 'package:statisfuel/repositories/consumption/implementation.dart';
import 'package:statisfuel/theme/theme_builder.dart';

class FakeDashboardRepository implements ConsumptionRepository {
  @override
  Future<Consumption?> getLastConsumption() async => Consumption(
        date: DateTime(2026, 12, 10),
        totalPrice: 1064.56,
        pricePerLiter: 1.759,
        liters: 36.7,
        distance: 1612.4,
      );

  @override
  Future<double> getAverageConsumption({
    required DateTime startDate,
    DateTime? endDate,
  }) async =>
      5.84;

  @override
  Future<double> getAverageCostPerKm({
    required DateTime startDate,
    DateTime? endDate,
  }) async =>
      0.104;

  @override
  Future<double> getAverageDistance({
    required DateTime startDate,
    DateTime? endDate,
  }) async =>
      1612.4;

  @override
  Future<double> getTotalDistance({
    required DateTime startDate,
    DateTime? endDate,
  }) async =>
      123456;

  @override
  Future<double> getTotalCost({
    required DateTime startDate,
    DateTime? endDate,
  }) async =>
      12345.67;

  @override
  Future<int> getTotalFillUps({
    required DateTime startDate,
    DateTime? endDate,
  }) async =>
      42;

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      super.noSuchMethod(invocation);
}

const a = DashboardCardType.averageConsumption;
const b = DashboardCardType.averageCostPerKm;
const c = DashboardCardType.totalCost;
const w = DashboardCardType.fillUps;

Future<void> pumpDashboard(
  WidgetTester tester, {
  Size size = const Size(400, 2400),
  bool dark = false,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    TranslationProvider(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: dark
            ? ThemeBuilder.getDarkTheme()
            : ThemeBuilder.getLightTheme(),
        home: Scaffold(body: PageView(children: const [DashboardPage()])),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void saveCards(List<DashboardCard> cards) =>
    SharedPreferences.setMockInitialValues({
      'dashboard_cards': jsonEncode([for (final x in cards) x.toJson()]),
    });

Finder tileOf(DashboardCardType type) => find.byKey(ValueKey(type));

Finder handleOf(DashboardCardType type) => find.descendant(
      of: tileOf(type),
      matching: find.byIcon(Icons.drag_handle),
    );

void main() {
  // The default test font is much wider than the font of the app.
  setUpAll(() async {
    final font = ByteData.sublistView(
      File('assets/fonts/Roboto-Bold.ttf').readAsBytesSync(),
    );
    for (final family in ['Roboto', 'Roboto Medium', 'MPLUSRounded1c']) {
      await (FontLoader(family)..addFont(Future.value(font))).load();
    }
  });

  setUp(() async {
    await initializeDateFormatting('fr');
    SharedPreferences.setMockInitialValues({});
    GetIt.I.registerSingleton<ConsumptionRepository>(FakeDashboardRepository());
  });
  tearDown(GetIt.I.reset);

  const narrowA = DashboardCard(a, wide: false);
  const narrowB = DashboardCard(b, wide: false);
  const narrowC = DashboardCard(c, wide: false);
  const wideW = DashboardCard(w, wide: true);

  Future<List<DashboardCard>> saved() async {
    final preferences = await SharedPreferences.getInstance();
    return [
      for (final item
          in jsonDecode(preferences.getString('dashboard_cards')!) as List)
        DashboardCard.fromJson(item as Map<String, dynamic>)!,
    ];
  }

  Future<void> startEditing(WidgetTester tester) async {
    await tester.longPress(find.byType(TVCard).first);
    await tester.pumpAndSettle();
    expect(find.byType(DashboardEditGrid), findsOneWidget);
  }

  Future<void> dragTo(
    WidgetTester tester,
    Finder from,
    Offset delta, {
    Duration hold = Duration.zero,
  }) async {
    final gesture = await tester.startGesture(tester.getCenter(from));
    await tester.pump(hold);
    for (var i = 0; i < 10; i++) {
      await gesture.moveBy(delta / 10);
      await tester.pump(const Duration(milliseconds: 50));
    }
    await gesture.up();
    await tester.pumpAndSettle();
  }

  group('layout', () {
    test('groups the narrow cards by two', () {
      expect(
        dashboardRows([narrowA, wideW, narrowB, narrowC]),
        [
          [narrowA],
          [wideW],
          [narrowB, narrowC],
        ],
      );
    });

    test('ignores unknown cards', () {
      expect(DashboardCard.fromJson({'type': 'unknown'}), isNull);
    });
  });

  testWidgets('shows every card by default', (tester) async {
    await pumpDashboard(tester);
    expect(find.byType(TVCard), findsNWidgets(DashboardCardType.values.length));
    expect(tester.takeException(), isNull);
  });

  for (final wide in [false, true]) {
    for (final width in [320.0, 400.0]) {
      testWidgets('every card fits (wide: $wide, screen: $width)',
          (tester) async {
        saveCards([
          for (final type in DashboardCardType.values)
            DashboardCard(type, wide: wide),
        ]);
        await pumpDashboard(tester, size: Size(width, 3000));
        expect(tester.takeException(), isNull);
        await startEditing(tester);
        expect(tester.takeException(), isNull);
      });
    }
  }

  testWidgets('removes, adds back and resizes a card', (tester) async {
    saveCards([narrowA, narrowB, wideW]);
    await pumpDashboard(tester);
    await startEditing(tester);

    await tester.tap(
      find.descendant(
        of: tileOf(a),
        matching: find.byIcon(Icons.delete_outline),
      ),
    );
    await tester.pumpAndSettle();
    expect(await saved(), [narrowB, wideW]);

    await tester.tap(find.text(a.title));
    await tester.pumpAndSettle();
    expect(await saved(), [narrowB, wideW, narrowA]);

    await tester.tap(
      find.descendant(of: tileOf(b), matching: find.byIcon(Icons.open_in_full)),
    );
    await tester.pumpAndSettle();
    const wideB = DashboardCard(b, wide: true);
    expect(await saved(), [wideB, wideW, narrowA]);

    // Changing the period computes the metrics again: the cards are kept.
    await tester.tap(find.text(t.period.sixMonths));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.dashboard.edit.done));
    await tester.pumpAndSettle();
    expect(find.byType(TVCard), findsNWidgets(3));

    // Same layout when the page is opened again.
    await tester.pumpWidget(const SizedBox());
    await pumpDashboard(tester);
    expect(find.byType(TVCard), findsNWidgets(3));
    expect(
      tester.getSize(tileOf(b)).width,
      greaterThan(tester.getSize(tileOf(a)).width * 2),
    );
  });

  testWidgets('moves a card across columns and rows', (tester) async {
    saveCards([narrowA, narrowB, wideW, narrowC]);
    await pumpDashboard(tester);
    await startEditing(tester);

    // Swaps the columns.
    await dragTo(tester, handleOf(a), const Offset(180, 0));
    expect(await saved(), [narrowB, narrowA, wideW, narrowC]);

    // A wide card, to the top.
    await dragTo(tester, handleOf(w), const Offset(0, -110));
    expect(await saved(), [wideW, narrowB, narrowA, narrowC]);

    // With a long press outside the handle.
    await dragTo(
      tester,
      find.descendant(of: tileOf(c), matching: find.text(c.title)),
      const Offset(0, -110),
      hold: const Duration(milliseconds: 600),
    );
    expect(await saved(), [wideW, narrowC, narrowB, narrowA]);
  });

  testWidgets('scrolls when a card is dragged to the edge', (tester) async {
    await pumpDashboard(tester, size: const Size(400, 500));
    await startEditing(tester);
    final scrollable = tester.state<ScrollableState>(
      find.descendant(
        of: find.byType(SingleChildScrollView),
        matching: find.byType(Scrollable),
      ),
    );
    final before = scrollable.position.pixels;
    final gesture = await tester
        .startGesture(tester.getCenter(handleOf(DashboardCardType.trend)));
    await gesture.moveBy(const Offset(0, 30));
    await gesture.moveTo(const Offset(350, 495));
    for (var i = 0; i < 100; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(scrollable.position.pixels, greaterThan(before + 200));
    await gesture.up();
    await tester.pumpAndSettle();
    expect((await saved()).first.type, isNot(DashboardCardType.trend));
    expect(tester.takeException(), isNull);
  });

  testWidgets('deletes every card, then restores the default ones',
      (tester) async {
    saveCards([wideW, narrowA]);
    await pumpDashboard(tester);
    expect(find.byIcon(Icons.more_vert), findsNothing);
    await startEditing(tester);

    Future<void> choose(String label) async {
      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
    }

    await choose(t.global.tiles.deleteAll);
    await tester.tap(find.text(t.global.forms.cancel));
    await tester.pumpAndSettle();
    expect(tileOf(w), findsOneWidget);

    await choose(t.global.tiles.deleteAll);
    await tester.tap(find.text(t.global.deleteAll));
    await tester.pumpAndSettle();
    expect(await saved(), isEmpty);

    await choose(t.global.tiles.restoreDefaults);
    expect(await saved(), defaultDashboardCards());
  });

  testWidgets('an empty dashboard can still be edited', (tester) async {
    saveCards([]);
    await pumpDashboard(tester);
    expect(find.text(t.dashboard.edit.empty), findsOneWidget);
    await tester.tap(find.text(t.dashboard.edit.title));
    await tester.pumpAndSettle();
    expect(find.byType(DashboardEditGrid), findsOneWidget);
  });
}
