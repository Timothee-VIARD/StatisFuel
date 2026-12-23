import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:statisfuel/global/fill_up_form/fill_up_calculator.dart';
import 'package:statisfuel/global/region/app_formats.dart';
import 'package:statisfuel/global/region/cubit/region_cubit.dart';
import 'package:statisfuel/global/region/cubit/region_state.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/history/filters/filter_labels.dart';
import 'package:statisfuel/pages/statistics/charts/chart_config.dart';
import 'package:statisfuel/pages/statistics/charts/default_charts.dart';
import 'package:statisfuel/utils/date.dart';
import 'package:statisfuel/utils/num.dart';

RegionState phone(String language, String? country) =>
    RegionState(deviceLocales: [Locale(language, country)]);

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(initializeDateFormatting);
  setUp(() => SharedPreferences.setMockInitialValues({}));
  tearDown(() {
    LocaleSettings.setLocaleSync(AppLocale.fr);
    AppFormats.date = AppDateFormat.dayMonthYear;
    AppFormats.currency = AppCurrency.eur;
  });

  Future<RegionCubit> createCubit() async {
    binding.platformDispatcher.localesTestValue = const [Locale('fr', 'FR')];
    addTearDown(binding.platformDispatcher.clearLocalesTestValue);
    final cubit = RegionCubit(await SharedPreferences.getInstance());
    addTearDown(cubit.close);
    return cubit;
  }

  test('every language has the same texts as French', () {
    Set<String> keys(String language) {
      final result = <String>{};
      void visit(dynamic node, String path) {
        if (node is Map<String, dynamic>) {
          node.forEach((key, value) => visit(value, '$path.$key'));
        } else {
          expect(node, isNotEmpty, reason: '$language$path');
          result.add(path);
        }
      }

      final file = File('lib/i18n/$language.i18n.json');
      visit(jsonDecode(file.readAsStringSync()), '');
      return result;
    }

    for (final locale in AppLocale.values) {
      expect(keys(locale.languageCode), keys('fr'), reason: locale.name);
    }
  });

  group('automatic values', () {
    test('follow the phone', () {
      final french = phone('fr', 'FR');
      expect(french.language, AppLocale.fr);
      expect(french.dateFormat, AppDateFormat.dayMonthYear);
      expect(french.currency, AppCurrency.eur);

      final american = phone('en', 'US');
      expect(american.language, AppLocale.en);
      expect(american.dateFormat, AppDateFormat.monthDayYear);
      expect(american.currency, AppCurrency.usd);

      expect(phone('en', 'GB').dateFormat, AppDateFormat.dayMonthYear);
      expect(phone('de', 'CH').currency, AppCurrency.chf);
    });

    test('fall back on English and the euro', () {
      expect(phone('ja', null).language, AppLocale.en);
      expect(phone('ja', null).currency, AppCurrency.eur);
    });

    test('the date follows a chosen language, not the currency', () {
      final state =
          phone('fr', 'FR').copyWith(chosenLanguage: () => AppLocale.de);
      expect(state.dateFormat, AppDateFormat.dayMonthYearDots);
      expect(state.currency, AppCurrency.eur);
    });
  });

  test('each setting is changed separately, saved and applied', () async {
    final cubit = await createCubit();
    await cubit.setLanguage(AppLocale.en);
    await cubit.setDateFormat(AppDateFormat.yearMonthDay);
    await cubit.setCurrency(AppCurrency.gbp);
    expect(t.settings.title, 'Settings');
    expect(DateTime(2026, 3, 9).toFormattedString(), '2026-03-09');
    expect(1234.5.toFormattedString(unit: AppFormats.price), '£1,234.50');

    final restarted = await createCubit();
    expect(restarted.state, cubit.state);

    await restarted.setLanguage(null);
    await restarted.setDateFormat(null);
    expect(t.settings.title, 'Paramètres');
    expect(DateTime(2026, 3, 9).toFormattedString(), '09/03/2026');
    expect((await createCubit()).state.chosenLanguage, isNull);
  });

  test('a change of the phone language is followed', () async {
    final cubit = await createCubit();
    cubit.didChangeLocales(const [Locale('es', 'MX')]);
    expect(LocaleSettings.currentLocale, AppLocale.es);
    expect(AppFormats.currency, AppCurrency.mxn);
  });

  test('numbers and units', () {
    String price() => ChartMetric.pricePerLiter.format(1.7);
    expect(price(), '1,70 €/L');
    expect(formatNumber(1.859), '1,859');

    LocaleSettings.setLocaleSync(AppLocale.en);
    AppFormats.currency = AppCurrency.usd;
    expect(price(), r'$1.70/L');
    expect(ChartMetric.costPerKm.format(-0.1), r'-$0.100/km');
    expect(ChartMetric.distance.format(600), '600 km');
    expect(
      priceRangeLabel((min: 1.6, max: 1.9), AppFormats.pricePerLiter),
      r'$1.60 – 1.90/L',
    );
    expect(formatNumber(1.859), '1.859');
    AppFormats.currency = AppCurrency.chf;
    expect(price(), 'CHF 1.70/L');
  });

  test('saved default charts are translated, not the texts of the user', () {
    final saved = defaultCharts();
    LocaleSettings.setLocaleSync(AppLocale.en);
    final chart = localizeDefaultTexts(saved.first);
    expect(chart.title, 'Consumption (L/100km)');
    expect(
      [for (final series in chart.series) series.label],
      ['Fill-up', 'Average over 5 fill-ups'],
    );
    expect(
      localizeDefaultTexts(saved.first.copyWith(title: 'Ma conso')).title,
      'Ma conso',
    );
    // A chart created by the user with the same title.
    final own =
        ChartConfig(id: '42', title: saved.first.title, series: const []);
    expect(localizeDefaultTexts(own).title, own.title);
  });
}
