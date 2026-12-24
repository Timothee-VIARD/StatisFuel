import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/history/card.dart';
import 'package:statisfuel/pages/history/filters/history_filter.dart';
import 'package:statisfuel/pages/history/history_page.dart';
import 'package:statisfuel/repositories/consumption/implementation.dart';
import 'package:statisfuel/theme/theme_builder.dart';

Consumption fillUp(
  DateTime date, {
  String? street = '1 rue A',
  double? pricePerLiter = 1.7,
  double? totalPrice = 60,
}) =>
    Consumption(
      date: date,
      pricePerLiter: pricePerLiter,
      totalPrice: totalPrice,
      liters: 35,
      distance: 600,
      mileage: 10000,
      location:
          street == null ? null : Location(street: street, locality: 'Lyon'),
    );

const stationA = '1 rue A, Lyon';
const stationB = '2 rue B, Lyon';

/// The most recent first, as in the repository.
List<Consumption> sampleData() => [
      fillUp(DateTime(2026, 4, 10), pricePerLiter: 1.9, totalPrice: 80),
      fillUp(DateTime(2026, 3, 10), street: '2 rue B', pricePerLiter: 1.8),
      fillUp(DateTime(2026, 2, 10), street: null, pricePerLiter: null),
      fillUp(DateTime(2026, 1, 10, 18), pricePerLiter: 1.6, totalPrice: 50),
    ];

class FakeHistoryRepository implements ConsumptionRepository {
  @override
  Future<List<Consumption>> getConsumptions() async => sampleData();

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      super.noSuchMethod(invocation);
}

Future<void> pumpHistory(
  WidgetTester tester, {
  Size size = const Size(360, 1400),
  bool dark = false,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    TranslationProvider(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: const Locale('fr'),
        supportedLocales: const [Locale('fr')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        theme: dark
            ? ThemeBuilder.getDarkTheme()
            : ThemeBuilder.getLightTheme(),
        home: const Scaffold(body: HistoryPage()),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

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
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    GetIt.I.registerSingleton<ConsumptionRepository>(FakeHistoryRepository());
  });
  tearDown(GetIt.I.reset);

  group('HistoryFilter', () {
    List<int> months(HistoryFilter filter) => [
          for (final consumption in sampleData())
            if (filter.matches(consumption)) consumption.date.month,
        ];

    test('keeps everything by default', () {
      expect(const HistoryFilter().isEmpty, isTrue);
      expect(months(const HistoryFilter()), [4, 3, 2, 1]);
    });

    test('includes the whole first and last days', () {
      expect(
        months(
          HistoryFilter(
            from: DateTime(2026, 1, 10),
            to: DateTime(2026, 2, 10),
          ),
        ),
        [2, 1],
      );
      expect(months(HistoryFilter(to: DateTime(2026, 1, 10))), [1]);
    });

    test('filters several stations, and the unknown one', () {
      expect(months(const HistoryFilter(stations: {stationA})), [4, 1]);
      expect(months(const HistoryFilter(stations: {stationB, ''})), [3, 2]);
    });

    test('includes the price bounds, not the unknown prices', () {
      expect(
        months(const HistoryFilter(pricePerLiter: (min: 1.6, max: 1.8))),
        [3, 1],
      );
      expect(
        months(const HistoryFilter(totalPrice: (min: 60, max: 80))),
        [4, 3, 2],
      );
    });

    test('combines the filters', () {
      const filter = HistoryFilter(
        stations: {stationA},
        totalPrice: (min: 60, max: 80),
      );
      expect(filter.count, 2);
      expect(months(filter), [4]);
    });
  });

  Future<void> openFilters(WidgetTester tester) async {
    await tester.tap(find.byTooltip(t.history.filters.title));
    await tester.pumpAndSettle();
  }

  testWidgets('filters by station, then removes the filter', (tester) async {
    await pumpHistory(tester);
    expect(find.byType(ConsumptionCard), findsNWidgets(4));

    await openFilters(tester);
    await tester.tap(find.text('$stationA (2)'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.history.filters.apply(count: 2)));
    await tester.pumpAndSettle();
    expect(find.byType(ConsumptionCard), findsNWidgets(2));
    expect(
      find.text(t.history.filters.results(count: 2, total: 4)),
      findsOneWidget,
    );

    await tester.tap(
      find.descendant(
        of: find.byType(InputChip),
        matching: find.byIcon(Icons.clear),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(ConsumptionCard), findsNWidgets(4));
    expect(find.byType(InputChip), findsNothing);
  });

  testWidgets('filters by price, back to no filter at both ends',
      (tester) async {
    await pumpHistory(tester);
    await openFilters(tester);
    final slider = find.byType(RangeSlider).first;
    final start = tester.getCenter(slider) -
        Offset(tester.getSize(slider).width / 2 - 24, 0);

    await tester.dragFrom(start, const Offset(120, 0));
    await tester.pumpAndSettle();
    expect(find.text(t.history.filters.apply(count: 2)), findsOneWidget);

    await tester.dragFrom(start + const Offset(120, 0), const Offset(-200, 0));
    await tester.pumpAndSettle();
    // The fill-up without price is displayed again.
    expect(find.text(t.history.filters.apply(count: 4)), findsOneWidget);
  });

  testWidgets('filters by date', (tester) async {
    await pumpHistory(tester);
    await openFilters(tester);
    await tester.tap(find.text(t.history.filters.allDates));
    await tester.pumpAndSettle();
    expect(find.byType(DateRangePickerDialog), findsOneWidget);

    // Typed, so that the test does not depend on the current month.
    await tester.tap(find.byIcon(Icons.edit_outlined));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, '10/01/2026');
    await tester.enterText(find.byType(TextField).last, '20/01/2026');
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.text('10/01/2026 – 20/01/2026'), findsOneWidget);
    await tester.tap(find.text(t.history.filters.apply(count: 1)));
    await tester.pumpAndSettle();
    expect(find.byType(ConsumptionCard), findsOneWidget);
  });

  testWidgets('no result: a button resets the filters', (tester) async {
    await pumpHistory(tester);
    await openFilters(tester);
    await tester.tap(find.text('$stationB (1)'));
    await tester.pumpAndSettle();
    final slider = find.byType(RangeSlider).first;
    await tester.dragFrom(
      tester.getCenter(slider) -
          Offset(tester.getSize(slider).width / 2 - 24, 0),
      const Offset(260, 0),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.history.filters.apply(count: 0)));
    await tester.pumpAndSettle();
    expect(find.text(t.history.filters.noResults), findsOneWidget);

    await tester.tap(find.text(t.history.filters.reset));
    await tester.pumpAndSettle();
    expect(find.byType(ConsumptionCard), findsNWidgets(4));
  });

  testWidgets('closing the filters without applying changes nothing',
      (tester) async {
    await pumpHistory(tester);
    await openFilters(tester);
    await tester.tap(find.text('$stationA (2)'));
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(180, 20));
    await tester.pumpAndSettle();
    expect(find.byType(ConsumptionCard), findsNWidgets(4));
  });
}
