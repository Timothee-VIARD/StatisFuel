import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/fill_up_form/fill_up_calculator.dart';
import 'package:statisfuel/global/profile/profile.dart';
import 'package:statisfuel/global/profile/profile_files.dart';
import 'package:statisfuel/global/theme/cubit/theme_cubit.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/dashboard/welcome_view.dart';
import 'package:statisfuel/pages/settings/settings_page.dart';
import 'package:statisfuel/repositories/consumption/implementation.dart';
import 'package:statisfuel/theme/app_theme_config.dart';

import 'fill_up_form_test.dart' show mockGeolocator;
import 'widget_test.dart' show prepareApp, pumpApp;

class MemoryRepository implements ConsumptionRepository {
  List<Consumption> data;

  MemoryRepository(this.data);

  @override
  Future<List<Consumption>> getConsumptions() async => data;

  @override
  Future<Consumption?> getLastConsumption() async => data.firstOrNull;

  @override
  Future<int> getTotalFillUps({
    required DateTime startDate,
    DateTime? endDate,
  }) async =>
      data.length;

  @override
  Future<void> replaceAllConsumptions(List<Consumption> consumptions) async =>
      data = consumptions;

  @override
  Future<void> createConsumption(Consumption consumption) async =>
      data = [consumption, ...data];

  @override
  Future<void> deleteAllConsumptions() async => data = [];

  /// Every average and total of the dashboard.
  @override
  dynamic noSuchMethod(Invocation invocation) => Future<double>.value(5.5);
}

class FakeFiles implements ProfileFiles {
  String? name;
  String? content;

  @override
  Future<bool> save(String name, String content) async {
    this.name = name;
    this.content = content;
    return true;
  }

  @override
  Future<String?> pick() async => content;
}

Consumption fillUp(int month) => Consumption(
      date: DateTime(2026, month, 10, 18, 30),
      totalPrice: 60.5,
      pricePerLiter: 1.729,
      liters: 35,
      distance: month == 1 ? null : 600,
      mileage: 10000,
      location: month == 1
          ? null
          : Location(
              street: '1, rue "A"',
              locality: 'Évry',
              country: 'France',
              latitude: 48.62,
              longitude: 2,
            ),
    );

Profile profile({Map<String, Object> preferences = const {}}) => Profile(
      exportedAt: DateTime(2026, 12, 24),
      fillUps: [fillUp(2), fillUp(1)],
      preferences: preferences,
    );

void main() {
  late MemoryRepository repository;
  late FakeFiles files;

  setUpAll(prepareApp);
  setUp(() {
    SharedPreferences.setMockInitialValues({'language': 'fr'});
    repository = MemoryRepository([fillUp(6)]);
    files = FakeFiles();
    GetIt.I.registerSingleton<ConsumptionRepository>(repository);
    GetIt.I.registerSingleton<ProfileFiles>(files);
  });
  tearDown(() {
    LocaleSettings.setLocaleSync(AppLocale.fr);
    return GetIt.I.reset();
  });

  group('Profile', () {
    test('keeps every value', () {
      final decoded = Profile.decode(
        profile(
          preferences: {
            'text': 'é',
            'flag': true,
            'number': 3,
            'list': ['a', 'b'],
          },
        ).encode(),
      );
      expect(
        decoded.fillUps.map((item) => '$item').toList(),
        profile().fillUps.map((item) => '$item').toList(),
      );
      expect(decoded.fillUps.first.location!.street, '1, rue "A"');
      expect(decoded.fillUps.first.costPerKm, isNotNull);
      expect(decoded.preferences, {
        'text': 'é',
        'flag': true,
        'number': 3,
        'list': ['a', 'b'],
      });
    });

    test('reads a profile exported under the previous name of the app', () {
      final json = jsonDecode(profile().encode()) as Map<String, dynamic>;
      expect(json['app'], 'Asek');

      final read = Profile.decode(jsonEncode({...json, 'app': 'StatisFuel'}));
      expect(read.fillUps, hasLength(profile().fillUps.length));
    });

    test('refuses the files that are not a usable profile', () {
      final json = jsonDecode(profile().encode()) as Map<String, dynamic>;
      Matcher invalid({bool isNewer = false}) => throwsA(
            isA<InvalidProfileException>()
                .having((error) => error.isNewer, 'isNewer', isNewer),
          );
      final text = profile().encode();
      for (final content in [
        '',
        'Date,Total Price',
        '{}',
        '[]',
        text.substring(0, text.length - 40),
        jsonEncode({...json, 'app': 'Other'}),
        jsonEncode({
          ...json,
          'fillUps': [
            {'date': 'hier'},
          ],
        }),
        jsonEncode({
          ...json,
          'preferences': {'a': null},
        }),
      ]) {
        expect(() => Profile.decode(content), invalid());
      }
      expect(
        () => Profile.decode(jsonEncode({...json, 'version': 99})),
        invalid(isNewer: true),
      );
    });
  });

  group('settings', () {
    Future<void> tapTile(WidgetTester tester, String title) async {
      await tester.ensureVisible(find.text(title));
      await tester.pumpAndSettle();
      await tester.tap(find.text(title));
      await tester.pumpAndSettle();
    }

    Future<void> openSettings(WidgetTester tester) async {
      await pumpApp(tester);
      await tester.tap(find.byTooltip(t.settings.title));
      await tester.pumpAndSettle();
    }

    /// Lets the notification disappear.
    Future<void> finish(WidgetTester tester) async {
      await tester.pump(const Duration(seconds: 10));
      await tester.pumpAndSettle();
    }

    testWidgets('exports, resets, then restores everything', (tester) async {
      SharedPreferences.setMockInitialValues({
        'language': 'fr',
        'theme_mode': AppThemeMode.dark.storageValue,
        'dashboard_cards': '[]',
      });
      await openSettings(tester);
      final before = '${repository.data}';
      await tapTile(tester, t.settings.data.exportProfile);
      expect(
        files.name,
        matches(RegExp(r'^asek_profile_\d{4}-\d\d-\d\d\.json$')),
      );
      await finish(tester);

      await tapTile(tester, t.settings.data.reset);
      await tester.tap(find.text(t.settings.data.resetAction));
      await tester.pumpAndSettle();
      final preferences = await SharedPreferences.getInstance();
      expect(repository.data, isEmpty);
      expect(preferences.getString('dashboard_cards'), isNot('[]'));
      final theme =
          tester.element(find.byType(Scaffold).last).read<ThemeCubit>();
      expect(theme.state.mode, AppThemeMode.system);
      // The phone of the tests is in English.
      expect(t.settings.title, 'Settings');
      // As at the first launch.
      expect(find.byType(SettingsPage), findsNothing);
      expect(find.byType(WelcomeView), findsOneWidget);
      await finish(tester);
      await tester.tap(find.byTooltip(t.settings.title));
      await tester.pumpAndSettle();

      await tapTile(tester, t.settings.data.importProfile);
      await tester.tap(find.text(t.settings.data.replace));
      await tester.pumpAndSettle();
      expect('${repository.data}', before);
      expect(preferences.getString('dashboard_cards'), '[]');
      expect(theme.state.mode, AppThemeMode.dark);
      expect(t.settings.title, 'Paramètres');
      await finish(tester);
    });

    testWidgets('a reset from another page shows the welcome message',
        (tester) async {
      await pumpApp(tester);
      await tester.tap(find.text(t.history.title));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip(t.settings.title));
      await tester.pumpAndSettle();
      await tapTile(tester, t.settings.data.reset);
      await tester.tap(find.text(t.settings.data.resetAction));
      await tester.pumpAndSettle();
      expect(find.byType(WelcomeView), findsOneWidget);
      await finish(tester);

      // The other pages say what will be there.
      await tester.tap(find.text(t.statistics.title));
      await tester.pumpAndSettle();
      expect(find.text(t.statistics.noFillUp), findsOneWidget);
      await tester.tap(find.text(t.history.title));
      await tester.pumpAndSettle();
      expect(find.text(t.consumption.noData), findsOneWidget);
    });

    testWidgets('the welcome message imports a profile', (tester) async {
      repository.data.clear();
      files.content = profile(preferences: {'language': 'fr'}).encode();
      await pumpApp(tester);
      final button = find.text(t.dashboard.welcome.importProfile);
      await tester.ensureVisible(button);
      await tester.pumpAndSettle();
      await tester.tap(button);
      await tester.pumpAndSettle();
      expect(repository.data, isNotEmpty);
      expect(find.byType(WelcomeView), findsNothing);
      await finish(tester);
    });

    testWidgets('the first fill-up replaces the welcome message',
        (tester) async {
      mockGeolocator((_) async => 0);
      repository.data.clear();
      await pumpApp(tester);
      final button = find.text(t.dashboard.welcome.addFirst);
      await tester.ensureVisible(button);
      await tester.pumpAndSettle();
      await tester.tap(button);
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const ValueKey(FillUpField.liters)),
        '40',
      );
      await tester.pump();
      await tester.tap(find.text(t.statistics.chart.save));
      await tester.pumpAndSettle();
      expect(repository.data, hasLength(1));
      expect(find.byType(WelcomeView), findsNothing);
      expect(find.text(t.dashboard.title), findsWidgets);
    });

    testWidgets('the welcome message fits a phone in every language',
        (tester) async {
      repository.data.clear();
      tester.platformDispatcher.textScaleFactorTestValue = 1.6;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final region = await pumpApp(tester);
      for (final language in AppLocale.values) {
        await region.setLanguage(language);
        await tester.pumpAndSettle();
        expect(find.byType(WelcomeView), findsOneWidget);
        expect(tester.takeException(), isNull, reason: language.name);
      }
    });

    testWidgets('the pages show the imported fill-ups', (tester) async {
      files.content = profile(preferences: {'language': 'fr'}).encode();
      await openSettings(tester);
      await tapTile(tester, t.settings.data.importProfile);
      await tester.tap(find.text(t.settings.data.replace));
      await tester.pumpAndSettle();
      await finish(tester);
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.history.title));
      await tester.pumpAndSettle();
      expect(find.text('10/02/2026'), findsOneWidget);
      expect(find.text('10/06/2026'), findsNothing);
    });

    testWidgets('cancelling changes nothing', (tester) async {
      files.content = profile().encode();
      await openSettings(tester);
      for (final title in [
        t.settings.data.importProfile,
        t.settings.data.deleteFillUps,
        t.settings.data.reset,
      ]) {
        await tapTile(tester, title);
        await tester.tap(find.text(t.global.forms.cancel));
        await tester.pumpAndSettle();
      }
      expect(repository.data.single.date.month, 6);
      final preferences = await SharedPreferences.getInstance();
      expect(preferences.getString('language'), 'fr');
    });

    testWidgets('an invalid file is refused', (tester) async {
      files.content = 'Date,Total Price';
      await openSettings(tester);
      await tapTile(tester, t.settings.data.importProfile);
      expect(find.text(t.settings.data.invalidProfile), findsOneWidget);
      expect(repository.data, hasLength(1));
      await finish(tester);
    });

    testWidgets('deleting the fill-ups keeps the settings', (tester) async {
      await openSettings(tester);
      await tapTile(tester, t.settings.data.deleteFillUps);
      await tester.tap(find.text(t.global.deleteAll));
      await tester.pumpAndSettle();
      expect(repository.data, isEmpty);
      final preferences = await SharedPreferences.getInstance();
      expect(preferences.getString('language'), 'fr');
      await finish(tester);
    });
  });
}
