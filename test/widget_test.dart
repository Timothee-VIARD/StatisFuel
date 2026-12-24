import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/bottom_navigation_bar/bottom_navigation_bar.dart';
import 'package:statisfuel/global/profile/profile_files.dart';
import 'package:statisfuel/global/region/app_formats.dart';
import 'package:statisfuel/global/region/cubit/region_cubit.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/main.dart';
import 'package:statisfuel/repositories/consumption/implementation.dart';

import '../scripts/build_privacy_page.dart';

class FakeRepository implements ConsumptionRepository {
  final List<Consumption> _data = [
    for (var month = 6; month > 0; month--)
      Consumption(
        id: month,
        date: DateTime(2026, month, 10),
        totalPrice: 60.0 + month,
        pricePerLiter: 1.7 + month / 100,
        liters: 35,
        distance: 600,
        mileage: 10000.0 + 600 * month,
        location: Location(street: '1 rue A', locality: 'Lyon'),
      ),
  ];

  @override
  Future<List<Consumption>> getConsumptions() async => _data;

  @override
  Future<Consumption?> getLastConsumption() async => _data.first;

  @override
  Future<int> getTotalFillUps({
    required DateTime startDate,
    DateTime? endDate,
  }) async =>
      _data.length;

  /// Every average and total of the dashboard.
  @override
  dynamic noSuchMethod(Invocation invocation) => Future<double>.value(5.5);
}

Future<RegionCubit> pumpApp(WidgetTester tester) async {
  tester.view.physicalSize = const Size(360, 760);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final region = RegionCubit(await SharedPreferences.getInstance());
  addTearDown(region.close);
  await tester
      .pumpWidget(TranslationProvider(child: MyApp(regionCubit: region)));
  await tester.pumpAndSettle();
  return region;
}

/// Fonts and dates of the app: the default test font is much wider.
Future<void> prepareApp() async {
  await initializeDateFormatting();
  final font = ByteData.sublistView(
    File('assets/fonts/Roboto-Bold.ttf').readAsBytesSync(),
  );
  for (final family in [
    'Roboto',
    'Roboto Medium',
    'MPLUSRounded1c',
    'Roboto Slab',
  ]) {
    await (FontLoader(family)..addFont(Future.value(font))).load();
  }
}

void main() {
  setUpAll(prepareApp);
  setUp(() {
    SharedPreferences.setMockInitialValues({'language': 'fr'});
    GetIt.I.registerSingleton<ConsumptionRepository>(FakeRepository());
    GetIt.I.registerSingleton<ProfileFiles>(ProfileFiles());
  });
  tearDown(() {
    LocaleSettings.setLocaleSync(AppLocale.fr);
    return GetIt.I.reset();
  });

  testWidgets('changing the language updates the whole app', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('Historique'));
    await tester.pumpAndSettle();
    expect(find.text('10/06/2026'), findsOneWidget);

    await tester.tap(find.byTooltip('Paramètres'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Langue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Deutsch'));
    await tester.pumpAndSettle();
    expect(find.text('Einstellungen'), findsOneWidget);
    expect(find.text('Design ändern'), findsOneWidget);

    // Still on the same page, in the new language and date format.
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('10.06.2026'), findsOneWidget);
    expect(find.text('Verlauf'), findsWidgets);
    expect(find.text('Historique'), findsNothing);
  });

  testWidgets('the currency is chosen in the settings', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.byTooltip('Paramètres'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Devise'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('CHF'));
    await tester.pumpAndSettle();
    expect(find.text('CHF'), findsOneWidget);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.textContaining('CHF'), findsWidgets);
    expect(find.textContaining('€'), findsNothing);
  });

  testWidgets('the tabs stay above the navigation bar of the phone',
      (tester) async {
    tester.view.padding = const FakeViewPadding(top: 24, bottom: 48);
    tester.view.viewPadding = const FakeViewPadding(top: 24, bottom: 48);
    await pumpApp(tester);
    final bar = tester.getRect(find.byType(CustomNavigationBar));
    expect(bar.bottom, lessThanOrEqualTo(760 - 48));
  });

  testWidgets('the privacy policy opens from the settings', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.byTooltip('Paramètres'));
    await tester.pumpAndSettle();
    final tile = find.text(t.settings.privacy.title);
    await tester.ensureVisible(tile);
    await tester.pumpAndSettle();
    await tester.tap(tile);
    await tester.pumpAndSettle();
    expect(find.text(t.settings.privacy.sections.first.title), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test('the public privacy policy has the texts of the app', () {
    expect(
      File('docs/privacy.html').readAsStringSync().replaceAll('\r\n', '\n'),
      buildPrivacyPage(),
      reason: 'Run: dart run scripts/build_privacy_page.dart',
    );
  });

  for (final language in AppLocale.values) {
    testWidgets('every page fits a phone in ${language.name}', (tester) async {
      SharedPreferences.setMockInitialValues({'language': language.name});
      final region = await pumpApp(tester);
      await region.setCurrency(AppCurrency.chf);
      await tester.pumpAndSettle();
      for (final title in [t.statistics.title, t.history.title]) {
        await tester.tap(find.text(title).last);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: title);
      }
      await tester.tap(find.byTooltip(t.settings.title));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }
}
