import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/fill_up_form/fill_up_calculator.dart';
import 'package:statisfuel/global/profile/profile.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/history/card.dart';
import 'package:statisfuel/pages/history/state/cubit.dart';
import 'package:statisfuel/repositories/consumption/fill_up_csv.dart';
import 'package:statisfuel/repositories/consumption/implementation.dart';

import 'fill_up_form_test.dart' show mockGeolocator, number, openForm, save;
import 'widget_test.dart' show prepareApp;

Consumption fillUp(
  int day, {
  double? liters,
  double? distance,
  double? price,
  bool partial = false,
}) =>
    Consumption(
      id: day,
      date: DateTime(2026, 3, day),
      liters: liters,
      distance: distance,
      totalPrice: price,
      isPartial: partial,
    );

/// 15 L then 33 L for 800 km: 6 L/100km.
List<Consumption> sample() => [
      fillUp(20, liters: 33, distance: 300, price: 60),
      fillUp(10, liters: 15, distance: 500, price: 20, partial: true),
      fillUp(1, liters: 30, distance: 600, price: 60),
    ];

class FakeRepository implements ConsumptionRepository {
  @override
  Future<List<Consumption>> getConsumptions() async {
    final data = sample();
    computeRatios(data);
    return data;
  }

  @override
  Future<void> replaceConsumption(Consumption consumption) async {}

  @override
  Future<void> deleteConsumption(int id) async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  setUpAll(prepareApp);

  List<double?> consumptionsOf(List<Consumption> data) {
    computeRatios(data);
    return [for (final item in data) item.litersPer100km];
  }

  group('computeRatios', () {
    test('a full tank counts the partial fill-ups before it', () {
      final data = sample();
      expect(consumptionsOf(data), [closeTo(6, 1e-9), null, 5]);
      expect(data.first.costPerKm, closeTo(0.1, 1e-9));
      expect(data[1].costPerKm, isNull);
    });

    test('several partial fill-ups in a row, and a new start after', () {
      expect(
        consumptionsOf([
          fillUp(1, liters: 10, distance: 200, partial: true),
          fillUp(2, liters: 10, distance: 200, partial: true),
          fillUp(3, liters: 40, distance: 600),
          fillUp(4, liters: 35, distance: 500),
        ]),
        [null, null, closeTo(6, 1e-9), closeTo(7, 1e-9)],
      );
    });

    test('nothing is guessed when a partial fill-up is incomplete', () {
      expect(
        consumptionsOf([
          fillUp(1, liters: 10, partial: true),
          fillUp(2, liters: 40, distance: 600),
          fillUp(3, liters: 30, distance: 500),
        ]),
        [null, null, 6],
      );
    });
  });

  test('exports keep the partial fill-ups', () {
    final flags = [false, true, false];
    final csv = FillUpCsv.encode(sample());
    expect(FillUpCsv.decode(csv).map((c) => c.isPartial), flags);
    final profile = Profile(
      exportedAt: DateTime(2026),
      fillUps: sample(),
      preferences: const {},
    );
    expect(
      Profile.decode(profile.encode()).fillUps.map((c) => c.isPartial),
      flags,
    );
  });

  test('a file without the column has full tanks; a bad value is refused', () {
    const header = 'Date,Total Price,Price Per Liter,Liters,Distance,Mileage,'
        'Place';
    expect(
      FillUpCsv.decode('$header,Note\n2026-03-14,1,,,,,,hello')
          .single
          .isPartial,
      isFalse,
    );
    expect(
      () => FillUpCsv.decode('$header,Partial\n2026-03-14,1,,,,,,maybe'),
      throwsA(isA<InvalidCsvLineException>()),
    );
  });

  test('the history updates the next full tank', () async {
    SharedPreferences.setMockInitialValues({});
    final cubit = HistoryCubit(consumptionRepository: FakeRepository());
    addTearDown(cubit.close);
    await cubit.loadConsumptions();
    double? first() => cubit.state.consumptions.first.litersPer100km;
    expect(first(), closeTo(6, 1e-9));
    await cubit.updateConsumption(sample()[1].copyWith(isPartial: false));
    expect(first(), closeTo(11, 1e-9));
    await cubit.updateConsumption(sample()[1]);
    expect(first(), closeTo(6, 1e-9));
    await cubit.deleteConsumption(10);
    expect(first(), closeTo(11, 1e-9));
  });

  group('form', () {
    setUp(() {
      mockGeolocator((_) async => 0);
      GetIt.I.registerSingleton<ConsumptionRepository>(FakeRepository());
    });
    tearDown(GetIt.I.reset);

    testWidgets('a new partial fill-up', (tester) async {
      final result = await openForm(tester);
      await tester.enterText(number(FillUpField.liters), '10');
      await tester.enterText(number(FillUpField.distance), '400');
      await tester.pump();
      expect(find.textContaining('2,50'), findsOneWidget);
      await tester.ensureVisible(find.byType(Switch));
      await tester.tap(find.byType(Switch));
      await tester.pumpAndSettle();
      expect(find.textContaining('2,50'), findsNothing);
      expect(find.text(t.consumption.form.partialPending), findsOneWidget);
      await save(tester);
      expect(result.saved!.isPartial, isTrue);
      expect(result.saved!.litersPer100km, isNull);
    });

    testWidgets('a full tank tells that it counts the partial ones',
        (tester) async {
      await openForm(tester, initial: sample().first);
      expect(find.textContaining('6,00'), findsOneWidget);
      expect(find.text(t.consumption.form.partialIncluded), findsOneWidget);
    });
  });

  testWidgets('the history shows a partial fill-up', (tester) async {
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(
            body: ConsumptionCard(
              consumption: sample()[1],
              onSave: (_) async => true,
              onDelete: (_) {},
            ),
          ),
        ),
      ),
    );
    expect(find.text(t.consumption.partial), findsOneWidget);
  });
}
