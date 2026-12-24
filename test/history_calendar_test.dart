import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/history/card.dart';
import 'package:statisfuel/pages/history/filters/history_filter.dart';
import 'package:statisfuel/pages/history/history_calendar.dart';
import 'package:statisfuel/pages/history/state/cubit.dart';
import 'package:statisfuel/repositories/consumption/implementation.dart';

import 'history_filter_test.dart' show fillUp, pumpHistory;

/// April (twice on the 10th, once on the 20th) and February 2026.
class FakeCalendarRepository implements ConsumptionRepository {
  @override
  Future<List<Consumption>> getConsumptions() async => [
        fillUp(DateTime(2026, 4, 20), totalPrice: 80),
        fillUp(DateTime(2026, 4, 10, 18), totalPrice: 50),
        fillUp(DateTime(2026, 4, 10, 8), totalPrice: null),
        fillUp(DateTime(2026, 2, 28), street: '2 rue B'),
      ];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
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
    GetIt.I.registerSingleton<ConsumptionRepository>(FakeCalendarRepository());
  });
  tearDown(GetIt.I.reset);

  final cards = find.byType(ConsumptionCard);
  Finder total(String text) => find.descendant(
        of: find.byType(FillUpValues).first,
        matching: find.text(text),
      );
  // The number can also be the one of a total.
  Finder day(int value) => find.text('$value').first;

  Future<void> openCalendar(WidgetTester tester) async {
    await pumpHistory(tester, size: const Size(360, 2000));
    await tester.tap(find.byTooltip(t.history.calendar.show));
    await tester.pumpAndSettle();
  }

  Future<void> tapTooltip(WidgetTester tester, String tooltip) async {
    await tester.tap(find.byTooltip(tooltip));
    await tester.pumpAndSettle();
  }

  testWidgets('opens on the month of the last fill-up, with its totals',
      (tester) async {
    await openCalendar(tester);
    expect(find.text('Avril 2026'), findsOneWidget);
    expect(cards, findsNWidgets(3));
    expect(total('3'), findsOneWidget);
    expect(total('130,00 €'), findsOneWidget);
  });

  testWidgets('a tap on a day shows its fill-ups, another tap the month',
      (tester) async {
    await openCalendar(tester);
    await tester.tap(day(10));
    await tester.pumpAndSettle();
    expect(cards, findsNWidgets(2));
    expect(total('50,00 €'), findsOneWidget);

    // Nothing on this day.
    await tester.tap(day(11));
    await tester.pumpAndSettle();
    expect(cards, findsNWidgets(2));

    await tester.tap(day(10));
    await tester.pumpAndSettle();
    expect(cards, findsNWidgets(3));
  });

  testWidgets('changes month, down to the first fill-up', (tester) async {
    await openCalendar(tester);
    await tapTooltip(tester, 'Mois précédent');
    expect(find.text('Mars 2026'), findsOneWidget);
    expect(find.text(t.history.calendar.empty), findsOneWidget);
    expect(cards, findsNothing);

    await tapTooltip(tester, 'Mois précédent');
    expect(find.text('Février 2026'), findsOneWidget);
    expect(cards, findsOneWidget);

    await tapTooltip(tester, 'Mois précédent');
    expect(find.text('Février 2026'), findsOneWidget);
    await tapTooltip(tester, 'Mois suivant');
    expect(find.text('Mars 2026'), findsOneWidget);
  });

  testWidgets('weeks start on Monday in French', (tester) async {
    await openCalendar(tester);
    // 1 April 2026 is a Wednesday, 6 April a Monday.
    expect(
      tester.getCenter(day(6)).dx,
      lessThan(tester.getCenter(day(7)).dx),
    );
    expect(
      tester.getCenter(day(5)).dx,
      greaterThan(tester.getCenter(day(6)).dx),
    );
    expect(tester.getCenter(day(1)).dx, tester.getCenter(day(8)).dx);
  });

  testWidgets('uses the filters', (tester) async {
    await openCalendar(tester);
    await tapTooltip(tester, t.history.filters.title);
    await tester.tap(find.text('2 rue B, Lyon (1)'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.history.filters.apply(count: 1)));
    await tester.pumpAndSettle();
    expect(find.text('Février 2026'), findsOneWidget);
    expect(cards, findsOneWidget);
  });

  testWidgets('the dates only filter the list', (tester) async {
    await pumpHistory(tester, size: const Size(360, 2000));
    await tapTooltip(tester, t.history.filters.title);
    expect(find.text(t.history.filters.allDates), findsOneWidget);
    await tester.tapAt(const Offset(180, 20));
    await tester.pumpAndSettle();
    tester
        .element(find.byType(ConsumptionCard).first)
        .read<HistoryCubit>()
        .setFilter(
          HistoryFilter(from: DateTime(2026, 2), to: DateTime(2026, 2, 28)),
        );
    await tester.pumpAndSettle();
    expect(cards, findsOneWidget);
    expect(find.byType(InputChip), findsOneWidget);

    // Not applied, displayed nor available in the calendar.
    await tapTooltip(tester, t.history.calendar.show);
    expect(find.text('Avril 2026'), findsOneWidget);
    expect(cards, findsNWidgets(3));
    expect(find.byType(InputChip), findsNothing);
    await tapTooltip(tester, t.history.filters.title);
    expect(find.text(t.history.filters.allDates), findsNothing);
    expect(find.text(t.history.filters.station), findsOneWidget);
    await tester.tap(find.text('2 rue B, Lyon (1)'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.history.filters.apply(count: 1)));
    await tester.pumpAndSettle();
    expect(find.byType(InputChip), findsOneWidget);

    // Back in the list, with the filter added in the calendar.
    await tapTooltip(tester, t.history.calendar.showList);
    expect(find.byType(InputChip), findsNWidgets(2));
    expect(cards, findsOneWidget);
  });

  testWidgets('the view is saved', (tester) async {
    await openCalendar(tester);
    await tester.pumpWidget(const SizedBox());
    await pumpHistory(tester);
    expect(find.byType(HistoryCalendar), findsOneWidget);

    await tapTooltip(tester, t.history.calendar.showList);
    expect(find.byType(HistoryCalendar), findsNothing);
    expect(cards, findsNWidgets(4));
  });

  testWidgets('fits a narrow screen with large texts', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await pumpHistory(tester, size: const Size(320, 2000));
    await tapTooltip(tester, t.history.calendar.show);
    expect(tester.takeException(), isNull);
  });
}
