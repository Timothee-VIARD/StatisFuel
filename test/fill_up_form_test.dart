import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/fill_up_form/fill_up_calculator.dart';
import 'package:statisfuel/global/fill_up_form/fill_up_form.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/repositories/consumption/implementation.dart';
import 'package:statisfuel/theme/theme_builder.dart';

Consumption existing() => Consumption(
      id: 2,
      date: DateTime(2026, 3, 10, 18, 30),
      totalPrice: 60,
      liters: 35.294,
      pricePerLiter: 1.7,
      distance: 600,
      mileage: 10600,
      location: Location(street: '1 rue A', locality: 'Lyon'),
    );

class FakeRepository implements ConsumptionRepository {
  @override
  Future<List<Consumption>> getConsumptions() async => [
        existing(),
        Consumption(id: 1, date: DateTime(2026, 2, 10), mileage: 10000),
      ];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class FormResult {
  Consumption? saved;
  bool deleted = false;

  /// The fill-up cannot be saved.
  bool isFailing = false;
}

Future<FormResult> openForm(
  WidgetTester tester, {
  Consumption? initial,
  Size size = const Size(360, 900),
  bool dark = false,
  bool settle = true,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final result = FormResult();
  await tester.pumpWidget(
    TranslationProvider(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: const Locale('fr'),
        supportedLocales: const [Locale('fr')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        theme:
            dark ? ThemeBuilder.getDarkTheme() : ThemeBuilder.getLightTheme(),
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => showFillUpForm(
                context,
                initial: initial,
                onSave: (consumption) async {
                  if (result.isFailing) {
                    return false;
                  }
                  result.saved = consumption;
                  return true;
                },
                onDelete: initial == null ? null : () => result.deleted = true,
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  if (settle) {
    await tester.pumpAndSettle();
  } else {
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
  }
  return result;
}

void mockGeolocator(Future<Object?> Function(MethodCall call) handler) =>
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('flutter.baseflow.com/geolocator'),
      handler,
    );

/// Permissions, as sent by the phone.
const denied = 0;
const whileInUse = 2;

Finder number(FillUpField field) => find.byKey(ValueKey(field));

String textOf(WidgetTester tester, FillUpField field) =>
    tester.widget<TextField>(number(field)).controller!.text;

Future<void> save(WidgetTester tester) async {
  await tester.tap(find.text(t.statistics.chart.save));
  await tester.pumpAndSettle();
}

void main() {
  // The default test font is much wider than the font of the app.
  setUpAll(() async {
    final font = ByteData.sublistView(
      File('assets/fonts/Roboto-Regular.ttf').readAsBytesSync(),
    );
    for (final family in ['Roboto', 'Roboto Medium', 'MPLUSRounded1c']) {
      await (FontLoader(family)..addFont(Future.value(font))).load();
    }
  });
  setUp(() {
    GetIt.I.registerSingleton<ConsumptionRepository>(FakeRepository());
    // The location service of the phone is off.
    mockGeolocator((_) async => false);
  });
  tearDown(GetIt.I.reset);

  group('FillUpCalculator', () {
    test('computes the third amount, whatever the order', () {
      final price = FillUpCalculator()
        ..edit(FillUpField.totalPrice, 60)
        ..edit(FillUpField.liters, 40);
      expect(price[FillUpField.pricePerLiter], 1.5);
      expect(price.isComputed(FillUpField.pricePerLiter), isTrue);

      final liters = FillUpCalculator()
        ..edit(FillUpField.pricePerLiter, 1.5)
        ..edit(FillUpField.totalPrice, 60);
      expect(liters[FillUpField.liters], 40);

      final total = FillUpCalculator()
        ..edit(FillUpField.liters, 40)
        ..edit(FillUpField.pricePerLiter, 1.5);
      expect(total[FillUpField.totalPrice], 60);
    });

    test('updates a computed value, never a typed one', () {
      final calculator = FillUpCalculator()
        ..edit(FillUpField.totalPrice, 60)
        ..edit(FillUpField.liters, 40)
        ..edit(FillUpField.liters, 30);
      expect(calculator[FillUpField.pricePerLiter], 2);
      calculator
        ..edit(FillUpField.pricePerLiter, 1.9)
        ..edit(FillUpField.liters, 40);
      expect(calculator[FillUpField.pricePerLiter], 1.9);
      expect(calculator[FillUpField.totalPrice], 60);
    });

    test('a cleared field stays empty', () {
      final calculator = FillUpCalculator(existing())
        ..edit(FillUpField.liters, null);
      expect(calculator[FillUpField.liters], isNull);
      expect(calculator[FillUpField.totalPrice], 60);
    });

    test('links the distance and the mileage', () {
      final calculator = FillUpCalculator()
        ..previousMileage = 10000
        ..edit(FillUpField.mileage, 10600);
      expect(calculator[FillUpField.distance], 600);
      calculator.edit(FillUpField.mileage, 9000);
      expect(calculator[FillUpField.distance], isNull);
      calculator
        ..edit(FillUpField.mileage, null)
        ..edit(FillUpField.distance, 500);
      expect(calculator[FillUpField.mileage], 10500);
    });

    test('previous mileage ignores the fill-up itself and later ones', () {
      final data = [
        existing(),
        Consumption(id: 1, date: DateTime(2026, 2, 10), mileage: 10000),
        Consumption(id: 3, date: DateTime(2026, 2, 20)),
      ];
      expect(previousMileageOf(data, DateTime(2026, 4)), 10600);
      expect(previousMileageOf(data, DateTime(2026, 4), excludedId: 2), 10000);
      expect(previousMileageOf(data, DateTime(2026)), isNull);
    });

    test('numbers accept a comma and keep their precision', () {
      expect(parseNumber('1,859'), 1.859);
      expect(parseNumber('1.859'), 1.859);
      expect(parseNumber(','), isNull);
      expect(formatNumber(35.294), '35,294');
      expect(formatNumber(60), '60');
      expect(formatNumber(null), '');
    });
  });

  group('FillUpForm', () {
    testWidgets('completes and saves a new fill-up', (tester) async {
      final result = await openForm(tester);
      final button = find.widgetWithText(
        FilledButton,
        t.statistics.chart.save,
      );
      expect(tester.widget<FilledButton>(button).onPressed, isNull);

      await tester.enterText(number(FillUpField.totalPrice), '60,00');
      await tester.enterText(number(FillUpField.liters), '40');
      await tester.enterText(number(FillUpField.mileage), '11200');
      await tester.pump();
      expect(textOf(tester, FillUpField.pricePerLiter), '1,5');
      expect(textOf(tester, FillUpField.distance), '600');
      expect(find.text(t.consumption.form.computed), findsNWidgets(2));

      await save(tester);
      expect(find.byType(FillUpForm), findsNothing);
      expect(result.saved!.totalPrice, 60);
      expect(result.saved!.pricePerLiter, 1.5);
      expect(result.saved!.distance, 600);
      expect(result.saved!.costPerKm, 0.1);
    });

    testWidgets('saving without a change keeps every value', (tester) async {
      final result = await openForm(tester, initial: existing());
      await save(tester);
      expect(result.saved.toString(), existing().toString());
    });

    testWidgets('a value and the place can be cleared', (tester) async {
      final result = await openForm(tester, initial: existing());
      await tester.enterText(number(FillUpField.mileage), '');
      await tester.enterText(find.byType(TextField).last, '');
      await save(tester);
      expect(result.saved!.id, 2);
      expect(result.saved!.mileage, isNull);
      expect(result.saved!.distance, 600);
      expect(result.saved!.location, isNull);
    });

    testWidgets('an address that is not found is kept', (tester) async {
      final result = await openForm(tester, initial: existing());
      await tester.enterText(find.byType(TextField).last, '3 rue C, Paris');
      await save(tester);
      expect(result.saved!.location!.title, '3 rue C, Paris');
    });

    test('a typed address survives the CSV export', () {
      final typed = Location.typed('3, rue C, Paris');
      final imported = Location().fromString(typed.toString());
      expect(typed.title, '3, rue C, Paris');
      expect(imported.locality, 'Paris');
      expect(imported.latitude, isNull);
    });

    testWidgets('a position that never comes does not block saving',
        (tester) async {
      mockGeolocator(
        (call) async => call.method == 'checkPermission'
            ? whileInUse
            : await Completer<Object?>().future,
      );
      final result = await openForm(tester, settle: false);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.enterText(number(FillUpField.totalPrice), '60');
      await tester.pump();
      await tester.tap(find.text(t.statistics.chart.save));
      await tester.pump(const Duration(seconds: 6));
      await tester.pumpAndSettle();
      expect(result.saved!.totalPrice, 60);
      expect(result.saved!.location, isNull);
    });

    testWidgets('asks for the position only once explained', (tester) async {
      final calls = <String>[];
      mockGeolocator((call) async {
        calls.add(call.method);
        return switch (call.method) {
          'isLocationServiceEnabled' => true,
          _ => denied,
        };
      });
      final texts = t.consumption.place;
      await openForm(tester);
      expect(calls, ['checkPermission']);
      expect(find.text(texts.unavailable), findsNothing);

      Future<void> tapPosition() async {
        final button = find.byTooltip(texts.utiliserMaPositionActuelle);
        await tester.ensureVisible(button);
        await tester.tap(button);
        await tester.pumpAndSettle();
      }

      await tapPosition();
      expect(find.text(texts.permission.text), findsOneWidget);
      await tester.tap(find.text(texts.permission.refuse));
      await tester.pumpAndSettle();
      expect(calls, isNot(contains('requestPermission')));

      await tapPosition();
      await tester.tap(find.text(texts.permission.accept));
      await tester.pumpAndSettle();
      expect(calls, contains('requestPermission'));
      expect(find.text(texts.unavailable), findsOneWidget);
    });

    testWidgets('the buttons stay above the navigation bar of the phone',
        (tester) async {
      tester.view.padding = const FakeViewPadding(bottom: 48);
      tester.view.viewPadding = const FakeViewPadding(bottom: 48);
      await openForm(tester, initial: existing());
      final button = find.widgetWithText(FilledButton, t.statistics.chart.save);
      expect(tester.getRect(button).bottom, lessThanOrEqualTo(900 - 48));
    });

    testWidgets('stays open when the fill-up is not saved', (tester) async {
      final result = await openForm(tester, initial: existing());
      result.isFailing = true;
      await tester.enterText(number(FillUpField.liters), '20');
      await save(tester);
      expect(result.saved, isNull);
      expect(find.text(t.consumption.form.saveError), findsOneWidget);
      expect(textOf(tester, FillUpField.liters), '20');

      result.isFailing = false;
      await save(tester);
      expect(result.saved!.liters, 20);
      expect(find.byType(FillUpForm), findsNothing);
    });

    testWidgets('asks before losing changes', (tester) async {
      final result = await openForm(tester, initial: existing());
      await tester.enterText(number(FillUpField.liters), '20');
      await tester.pump();
      await tester.tap(find.byTooltip(t.consumption.form.close));
      await tester.pumpAndSettle();
      expect(find.text(t.consumption.form.discardConfirm), findsOneWidget);
      await tester.tap(find.text(t.global.forms.cancel));
      await tester.pumpAndSettle();
      expect(textOf(tester, FillUpField.liters), '20');

      await tester.tap(find.byTooltip(t.consumption.form.close));
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.consumption.form.discard));
      await tester.pumpAndSettle();
      expect(find.byType(FillUpForm), findsNothing);
      expect(result.saved, isNull);
    });

    testWidgets('closes at once without changes', (tester) async {
      await openForm(tester, initial: existing());
      await tester.tap(find.byTooltip(t.consumption.form.close));
      await tester.pumpAndSettle();
      expect(find.byType(FillUpForm), findsNothing);
    });

    testWidgets('asks before deleting', (tester) async {
      final result = await openForm(tester, initial: existing());
      await tester.tap(find.text(t.global.delete));
      await tester.pumpAndSettle();
      expect(result.deleted, isFalse);
      await tester.tap(find.widgetWithText(FilledButton, t.global.delete));
      await tester.pumpAndSettle();
      expect(result.deleted, isTrue);
      expect(find.byType(FillUpForm), findsNothing);
    });

    testWidgets('fits a small screen with the keyboard open', (tester) async {
      await openForm(tester, initial: existing(), size: const Size(320, 568));
      tester.view.viewInsets = const FakeViewPadding(bottom: 260);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text(t.statistics.chart.save), findsOneWidget);
    });
  });
}
