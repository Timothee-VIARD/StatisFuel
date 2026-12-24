import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/fill_up_form/fill_up_calculator.dart';
import 'package:statisfuel/global/fill_up_form/fill_up_form.dart';
import 'package:statisfuel/global/load_error.dart';
import 'package:statisfuel/global/profile/profile_files.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/repositories/consumption/fill_up_csv.dart';
import 'package:statisfuel/repositories/consumption/implementation.dart';

import 'fill_up_form_test.dart' show mockGeolocator, number, save;
import 'widget_test.dart' as app;

/// Database that can break down.
class FailingRepository extends app.FakeRepository {
  bool isReadable = true;
  bool isWritable = true;
  int saved = 0;
  Future<({int added, int skipped})> Function()? onImport;

  @override
  Future<List<Consumption>> getConsumptions() async =>
      isReadable ? await super.getConsumptions() : throw StateError('secret');

  @override
  Future<Consumption?> getLastConsumption() async => isReadable
      ? await super.getLastConsumption()
      : throw StateError('secret');

  void _write() {
    if (!isWritable) {
      throw StateError('secret');
    }
    saved++;
  }

  @override
  Future<void> createConsumption(Consumption consumption) async => _write();

  @override
  Future<void> replaceConsumption(Consumption consumption) async => _write();

  @override
  Future<void> deleteConsumption(int id) async => _write();

  @override
  Future<({int added, int skipped})> importFromCsv() => onImport!();
}

void main() {
  late FailingRepository repository;

  setUpAll(app.prepareApp);
  setUp(() {
    SharedPreferences.setMockInitialValues({'language': 'fr'});
    repository = FailingRepository();
    GetIt.I.registerSingleton<ConsumptionRepository>(repository);
    GetIt.I.registerSingleton<ProfileFiles>(ProfileFiles());
    mockGeolocator((_) async => 0);
  });
  tearDown(() {
    LocaleSettings.setLocaleSync(AppLocale.fr);
    return GetIt.I.reset();
  });

  testWidgets('a page that cannot be read says so and tries again',
      (tester) async {
    repository.isReadable = false;
    await app.pumpApp(tester);
    for (final title in [
      t.dashboard.title,
      t.statistics.title,
      t.history.title,
    ]) {
      repository.isReadable = false;
      await tester.tap(find.text(title).last);
      await tester.pumpAndSettle();
      expect(find.byType(LoadError), findsOneWidget, reason: title);
      expect(find.textContaining('secret'), findsNothing);

      repository.isReadable = true;
      await tester.tap(find.text(t.global.retry));
      await tester.pumpAndSettle();
      expect(find.byType(LoadError), findsNothing, reason: title);
    }
  });

  testWidgets('a new fill-up that is not saved stays in the form',
      (tester) async {
    await app.pumpApp(tester);
    repository.isWritable = false;
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    await tester.enterText(number(FillUpField.totalPrice), '60');
    await tester.pump();
    await save(tester);
    expect(find.text(t.consumption.form.saveError), findsOneWidget);

    // Saved, even if the dashboard cannot be read afterwards: a second try
    // would add it twice.
    repository
      ..isWritable = true
      ..isReadable = false;
    await save(tester);
    expect(find.byType(FillUpForm), findsNothing);
    expect(repository.saved, 1);
  });

  testWidgets('a fill-up that is not deleted stays in the history',
      (tester) async {
    await app.pumpApp(tester);
    await tester.tap(find.text(t.history.title));
    await tester.pumpAndSettle();
    repository.isWritable = false;
    await tester.tap(find.text('10/06/2026'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.global.delete));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.global.delete).last);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text(t.history.messages.deleteError), findsOneWidget);
    expect(find.text('10/06/2026'), findsOneWidget);
    await tester.pumpAndSettle(const Duration(seconds: 5));
  });

  testWidgets('the import tells what happened', (tester) async {
    final texts = t.settings.data.csvImport;
    await app.pumpApp(tester);
    await tester.tap(find.byTooltip(t.settings.title));
    await tester.pumpAndSettle();
    final tile = find.text(t.settings.data.importFillUps);
    await tester.ensureVisible(tile);
    await tester.pumpAndSettle();
    for (final (result, message) in [
      ((added: 3, skipped: 0), texts.added(added: 3)),
      ((added: 3, skipped: 2), texts.addedAndSkipped(added: 3, skipped: 2)),
      ((added: 0, skipped: 2), texts.nothingNew),
      ((added: 0, skipped: 0), texts.noFillUp),
      (const InvalidCsvException(), texts.invalidFile),
      (
        const InvalidCsvLineException(4, 'abc'),
        texts.invalidLine(line: 4, value: 'abc'),
      ),
    ]) {
      repository.onImport = () async =>
          result is ({int added, int skipped}) ? result : throw result;
      await tester.tap(tile);
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      expect(find.text(message), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpAndSettle(const Duration(seconds: 5));
    }
  });
}
