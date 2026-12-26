///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'strings.g.dart';

// Path: <root>
class TranslationsDe with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsDe({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.de,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <de>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	late final TranslationsDe _root = this; // ignore: unused_field

	@override 
	TranslationsDe $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsDe(meta: meta ?? this.$meta);

	// Translations
	@override String get app_title => 'Asek';
	@override late final _TranslationsGlobalDe global = _TranslationsGlobalDe._(_root);
	@override late final _TranslationsSettingsDe settings = _TranslationsSettingsDe._(_root);
	@override late final _TranslationsUnitDe unit = _TranslationsUnitDe._(_root);
	@override late final _TranslationsConsumptionDe consumption = _TranslationsConsumptionDe._(_root);
	@override late final _TranslationsDashboardDe dashboard = _TranslationsDashboardDe._(_root);
	@override late final _TranslationsHistoryDe history = _TranslationsHistoryDe._(_root);
	@override late final _TranslationsPeriodDe period = _TranslationsPeriodDe._(_root);
	@override late final _TranslationsStatisticsDe statistics = _TranslationsStatisticsDe._(_root);
}

// Path: global
class _TranslationsGlobalDe implements TranslationsGlobalFr {
	_TranslationsGlobalDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get loading => 'Wird geladen...';
	@override late final _TranslationsGlobalFormsDe forms = _TranslationsGlobalFormsDe._(_root);
	@override late final _TranslationsGlobalDateDe date = _TranslationsGlobalDateDe._(_root);
	@override late final _TranslationsGlobalTilesDe tiles = _TranslationsGlobalTilesDe._(_root);
	@override String get confirm => 'Bestätigen';
	@override String get delete => 'Löschen';
	@override String get deleteAll => 'Alles löschen';
	@override String get yes => 'Ja';
	@override String get no => 'Nein';
	@override late final _TranslationsGlobalCsvDe csv = _TranslationsGlobalCsvDe._(_root);
	@override String get loadError => 'Ihre Tankfüllungen konnten nicht gelesen werden.';
	@override String get retry => 'Erneut versuchen';
}

// Path: settings
class _TranslationsSettingsDe implements TranslationsSettingsFr {
	_TranslationsSettingsDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Einstellungen';
	@override String get appearance => 'Darstellung';
	@override String get changeTheme => 'Design ändern';
	@override late final _TranslationsSettingsThemesDe themes = _TranslationsSettingsThemesDe._(_root);
	@override String get region => 'Sprache und Region';
	@override String get language => 'Sprache';
	@override String get dateFormat => 'Datumsformat';
	@override String get currency => 'Währung';
	@override String get automatic => 'Automatisch';
	@override String automaticValue({required Object value}) => 'Automatisch (${value})';
	@override String get languageHint => 'Automatisch: Sprache des Telefons.';
	@override String get dateFormatHint => 'Automatisch: folgt der Sprache.';
	@override String get currencyHint => 'Automatisch: folgt der Region des Telefons. Bereits erfasste Beträge werden nicht umgerechnet.';
	@override late final _TranslationsSettingsDataDe data = _TranslationsSettingsDataDe._(_root);
	@override late final _TranslationsSettingsPrivacyDe privacy = _TranslationsSettingsPrivacyDe._(_root);
}

// Path: unit
class _TranslationsUnitDe implements TranslationsUnitFr {
	_TranslationsUnitDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get distance => 'km';
	@override String get volume => 'L';
	@override String get litersPer100km => 'L/100km';
	@override String get fillUps => 'Tankfüllungen';
}

// Path: consumption
class _TranslationsConsumptionDe implements TranslationsConsumptionFr {
	_TranslationsConsumptionDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get warningDeleteAll => 'Möchten Sie wirklich alle Tankfüllungen löschen?';
	@override String get noData => 'Ihre Tankfüllungen erscheinen hier.';
	@override String get totalPrice => 'Gesamtpreis';
	@override String get volume => 'Menge';
	@override String get liters => 'Liter';
	@override String get distance => 'Strecke';
	@override String get mileage => 'Kilometerstand';
	@override String get pricePerLiter => 'Preis/Liter';
	@override String get modify => 'Bearbeiten';
	@override late final _TranslationsConsumptionPlaceDe place = _TranslationsConsumptionPlaceDe._(_root);
	@override String get date => 'Datum';
	@override String get newConsumption => 'Neue Tankfüllung';
	@override late final _TranslationsConsumptionFormDe form = _TranslationsConsumptionFormDe._(_root);
	@override String get incomplete => 'Unvollständige Tankfüllung';
	@override String get partial => 'Teilbetankung';
}

// Path: dashboard
class _TranslationsDashboardDe implements TranslationsDashboardFr {
	_TranslationsDashboardDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Übersicht';
	@override String get averageConsumption => 'Ø-Verbrauch';
	@override String get averageCostPerKm => 'Ø-Kosten pro km';
	@override String get addConsumption => 'Tankfüllung hinzufügen';
	@override String get lastConsumptionInfo => 'Infos zur letzten Tankfüllung';
	@override String get averageDistanceBetweenFillUps => 'Ø-Strecke zwischen Tankfüllungen';
	@override String get estimatedDistanceBeforeNextFillUp => 'Geschätzte Strecke bis zur nächsten Tankfüllung';
	@override String get distanceDriven => 'Gefahrene Strecke';
	@override String get expense => 'Ausgaben';
	@override String get fillUps => 'Anzahl der Tankfüllungen';
	@override String get date => 'Datum';
	@override String get literPrice => 'Literpreis';
	@override String get volume => 'Menge';
	@override String get cost => 'Kosten';
	@override String get distance => 'Strecke';
	@override String get consumption => 'Verbrauch';
	@override String get quickAction => 'Schnellaktion';
	@override String get info => 'Information';
	@override String comparedToAverage({required Object period}) => 'im Vergleich zum Durchschnitt ${period}';
	@override late final _TranslationsDashboardEditDe edit = _TranslationsDashboardEditDe._(_root);
	@override late final _TranslationsDashboardWelcomeDe welcome = _TranslationsDashboardWelcomeDe._(_root);
}

// Path: history
class _TranslationsHistoryDe implements TranslationsHistoryFr {
	_TranslationsHistoryDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Verlauf';
	@override late final _TranslationsHistoryMessagesDe messages = _TranslationsHistoryMessagesDe._(_root);
	@override late final _TranslationsHistoryFiltersDe filters = _TranslationsHistoryFiltersDe._(_root);
	@override late final _TranslationsHistoryCalendarDe calendar = _TranslationsHistoryCalendarDe._(_root);
}

// Path: period
class _TranslationsPeriodDe implements TranslationsPeriodFr {
	_TranslationsPeriodDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get threeMonths => '3 Mon.';
	@override String get sixMonths => '6 Mon.';
	@override String get oneYear => '1 Jahr';
	@override String get all => 'Alle';
	@override late final _TranslationsPeriodRangeDe range = _TranslationsPeriodRangeDe._(_root);
}

// Path: statistics
class _TranslationsStatisticsDe implements TranslationsStatisticsFr {
	_TranslationsStatisticsDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Statistiken';
	@override String get average => 'Durchschnitt';
	@override String get noDataForPeriod => 'Keine Daten für diesen Zeitraum';
	@override late final _TranslationsStatisticsConsumptionChartDe consumptionChart = _TranslationsStatisticsConsumptionChartDe._(_root);
	@override late final _TranslationsStatisticsExpensesChartDe expensesChart = _TranslationsStatisticsExpensesChartDe._(_root);
	@override late final _TranslationsStatisticsPricePerLiterChartDe pricePerLiterChart = _TranslationsStatisticsPricePerLiterChartDe._(_root);
	@override late final _TranslationsStatisticsCostPerKmChartDe costPerKmChart = _TranslationsStatisticsCostPerKmChartDe._(_root);
	@override late final _TranslationsStatisticsEditDe edit = _TranslationsStatisticsEditDe._(_root);
	@override late final _TranslationsStatisticsMonthlyComparisonDe monthlyComparison = _TranslationsStatisticsMonthlyComparisonDe._(_root);
	@override late final _TranslationsStatisticsBestWorstFillUpDe bestWorstFillUp = _TranslationsStatisticsBestWorstFillUpDe._(_root);
	@override late final _TranslationsStatisticsChartDe chart = _TranslationsStatisticsChartDe._(_root);
	@override late final _TranslationsStatisticsStationsRankingDe stationsRanking = _TranslationsStatisticsStationsRankingDe._(_root);
	@override late final _TranslationsStatisticsStationsMapDe stationsMap = _TranslationsStatisticsStationsMapDe._(_root);
	@override String get noFillUp => 'Ihre Statistiken erscheinen hier nach der ersten Tankfüllung.';
}

// Path: global.forms
class _TranslationsGlobalFormsDe implements TranslationsGlobalFormsFr {
	_TranslationsGlobalFormsDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get required => 'Dieses Feld ist erforderlich';
	@override String get invalid => 'Dieses Feld ist ungültig';
	@override String get save => 'Speichern';
	@override String get cancel => 'Abbrechen';
	@override String get success => 'Erfolgreich gespeichert';
	@override String get error => 'Ein Fehler ist aufgetreten';
	@override String get notSpecified => 'Nicht angegeben';
}

// Path: global.date
class _TranslationsGlobalDateDe implements TranslationsGlobalDateFr {
	_TranslationsGlobalDateDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get noDate => 'Unbekanntes Datum';
	@override String get formatReadable => 'd. MMMM yyyy';
	@override String get monthFormat => 'MMMM';
	@override String get monthShortFormat => 'MMM';
	@override String get monthYearFormat => 'MMMM yyyy';
}

// Path: global.tiles
class _TranslationsGlobalTilesDe implements TranslationsGlobalTilesFr {
	_TranslationsGlobalTilesDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get restoreDefaults => 'Standardkacheln wiederherstellen';
	@override String get deleteAll => 'Alle Kacheln löschen';
}

// Path: global.csv
class _TranslationsGlobalCsvDe implements TranslationsGlobalCsvFr {
	_TranslationsGlobalCsvDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get saveTitle => 'CSV-Datei speichern';
	@override String get exportCancelled => 'Export abgebrochen';
	@override String get importCancelled => 'Keine Datei ausgewählt';
}

// Path: settings.themes
class _TranslationsSettingsThemesDe implements TranslationsSettingsThemesFr {
	_TranslationsSettingsThemesDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get system => 'System';
	@override String get light => 'Hell';
	@override String get dark => 'Dunkel';
}

// Path: settings.data
class _TranslationsSettingsDataDe implements TranslationsSettingsDataFr {
	_TranslationsSettingsDataDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Daten';
	@override String get exportProfile => 'Vollständiges Profil exportieren';
	@override String get exportProfileHint => 'Tankfüllungen, Kacheln und Einstellungen, um nach einer Neuinstallation alles wiederzufinden.';
	@override String get importProfile => 'Profil importieren';
	@override String get importProfileHint => 'Ersetzt alle aktuellen Daten.';
	@override String get exportFillUps => 'Tankfüllungen exportieren';
	@override String get exportFillUpsHint => 'CSV-Datei, lesbar in einer Tabellenkalkulation.';
	@override String get importFillUps => 'Tankfüllungen importieren';
	@override String get importFillUpsHint => 'Fügt die Tankfüllungen einer CSV-Datei zu denen der App hinzu.';
	@override String get deleteFillUps => 'Alle Tankfüllungen löschen';
	@override String get deleteFillUpsHint => 'Kacheln und Einstellungen bleiben erhalten.';
	@override String get reset => 'App zurücksetzen';
	@override String get resetHint => 'Löscht Tankfüllungen, Kacheln und Einstellungen.';
	@override String importConfirm({required Object date, required Object count, required Object current}) => 'Profil vom ${date} mit ${count} Tankfüllungen. Es ersetzt Ihre aktuellen Daten: ${current} Tankfüllungen, Kacheln und Einstellungen.';
	@override String get replace => 'Ersetzen';
	@override String get resetConfirm => 'Alle Tankfüllungen, Kacheln und Einstellungen endgültig löschen? Exportieren Sie am besten vorher Ihr Profil.';
	@override String get resetAction => 'Zurücksetzen';
	@override String get profileExported => 'Profil exportiert';
	@override String get profileImported => 'Profil importiert';
	@override String get resetDone => 'App zurückgesetzt';
	@override String get invalidProfile => 'Diese Datei ist kein gültiges Asek-Profil.';
	@override String get newerProfile => 'Dieses Profil stammt aus einer neueren Version: Aktualisieren Sie die App.';
	@override late final _TranslationsSettingsDataCsvImportDe csvImport = _TranslationsSettingsDataCsvImportDe._(_root);
}

// Path: settings.privacy
class _TranslationsSettingsPrivacyDe implements TranslationsSettingsPrivacyFr {
	_TranslationsSettingsPrivacyDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get section => 'Datenschutz';
	@override String get title => 'Datenschutzerklärung';
	@override String get hint => 'Was die App mit Ihren Daten macht.';
	@override String get updated => 'Letzte Aktualisierung: 24. Dezember 2026';
	@override List<dynamic> get sections => [
		_TranslationsSettingsPrivacy$sections$0i0$De._(_root),
		_TranslationsSettingsPrivacy$sections$0i1$De._(_root),
		_TranslationsSettingsPrivacy$sections$0i2$De._(_root),
		_TranslationsSettingsPrivacy$sections$0i3$De._(_root),
		_TranslationsSettingsPrivacy$sections$0i4$De._(_root),
		_TranslationsSettingsPrivacy$sections$0i5$De._(_root),
		_TranslationsSettingsPrivacy$sections$0i6$De._(_root),
		_TranslationsSettingsPrivacy$sections$0i7$De._(_root),
		_TranslationsSettingsPrivacy$sections$0i8$De._(_root),
	];
}

// Path: consumption.place
class _TranslationsConsumptionPlaceDe implements TranslationsConsumptionPlaceFr {
	_TranslationsConsumptionPlaceDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get label => 'Ort';
	@override String get utiliserMaPositionActuelle => 'Meinen aktuellen Standort verwenden';
	@override String get hint => 'Adresse oder Stadt';
	@override String get unavailable => 'Standort nicht verfügbar, Sie können die Adresse eingeben.';
	@override String get notFound => 'Adresse nicht gefunden: Sie wird unverändert gespeichert.';
	@override late final _TranslationsConsumptionPlacePermissionDe permission = _TranslationsConsumptionPlacePermissionDe._(_root);
}

// Path: consumption.form
class _TranslationsConsumptionFormDe implements TranslationsConsumptionFormFr {
	_TranslationsConsumptionFormDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get newTitle => 'Neue Tankfüllung';
	@override String get editTitle => 'Tankfüllung bearbeiten';
	@override String get close => 'Schließen';
	@override String get fuel => 'Kraftstoff';
	@override String get trip => 'Fahrt';
	@override String get computed => 'Berechnet';
	@override String get partialHint => 'Der Tank wurde nicht ganz gefüllt';
	@override String get partialPending => 'Der Verbrauch wird bei der nächsten Volltankung berechnet.';
	@override String get partialIncluded => 'Einschließlich der vorherigen Teilbetankungen';
	@override String previousMileage({required Object value}) => 'Vorheriger Stand: ${value}';
	@override String deleteConfirm({required Object date}) => 'Tankfüllung vom ${date} löschen?';
	@override String get discardConfirm => 'Schließen, ohne die Änderungen zu speichern?';
	@override String get discard => 'Nicht speichern';
	@override String get saveError => 'Die Tankfüllung konnte nicht gespeichert werden. Ihre Eingaben sind noch da: Versuchen Sie es erneut.';
}

// Path: dashboard.edit
class _TranslationsDashboardEditDe implements TranslationsDashboardEditFr {
	_TranslationsDashboardEditDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Übersicht bearbeiten';
	@override String get period => 'Zeitraum der Kennzahlen';
	@override String get done => 'Fertig';
	@override String get deleteAllConfirm => 'Alle Kacheln der Übersicht löschen? Sie können sie wieder hinzufügen oder die Standardkacheln wiederherstellen.';
	@override String get cards => 'Angezeigte Karten';
	@override String get cardsHint => 'Ziehen Sie eine Karte, um sie zu verschieben.';
	@override String get available => 'Verfügbare Karten';
	@override String get allAdded => 'Alle Karten werden angezeigt.';
	@override String get empty => 'Keine Karte angezeigt';
	@override String get add => 'Karte hinzufügen';
	@override String get remove => 'Karte entfernen';
	@override String get expand => 'Auf zwei Spalten vergrößern';
	@override String get shrink => 'Auf eine Spalte verkleinern';
}

// Path: dashboard.welcome
class _TranslationsDashboardWelcomeDe implements TranslationsDashboardWelcomeFr {
	_TranslationsDashboardWelcomeDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Willkommen!';
	@override String get text => 'Notieren Sie jede Tankfüllung, die App berechnet den Rest.';
	@override String get consumption => 'Ihr Verbrauch, Tankfüllung für Tankfüllung';
	@override String get costs => 'Was Sie jeder Kilometer wirklich kostet';
	@override String get privacy => 'Ihre Tankfüllungen bleiben auf Ihrem Telefon, ohne Konto';
	@override String get addFirst => 'Erste Tankfüllung hinzufügen';
	@override String get importProfile => 'Ich habe bereits ein exportiertes Profil';
}

// Path: history.messages
class _TranslationsHistoryMessagesDe implements TranslationsHistoryMessagesFr {
	_TranslationsHistoryMessagesDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get updated => 'Tankfüllung aktualisiert';
	@override String get deleted => 'Tankfüllung gelöscht';
	@override String get deletedAll => 'Alle Tankfüllungen gelöscht';
	@override String get exported => 'CSV-Export abgeschlossen';
	@override String get deleteError => 'Die Tankfüllung konnte nicht gelöscht werden.';
}

// Path: history.filters
class _TranslationsHistoryFiltersDe implements TranslationsHistoryFiltersFr {
	_TranslationsHistoryFiltersDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Filtern';
	@override String get allDates => 'Alle Daten';
	@override String get station => 'Tankstelle';
	@override String showAllStations({required Object count}) => 'Alle ${count} Tankstellen anzeigen';
	@override String get reset => 'Zurücksetzen';
	@override String apply({required Object count}) => 'Ergebnisse anzeigen (${count})';
	@override String results({required Object count, required Object total}) => 'Ergebnisse: ${count} von ${total}';
	@override String get noResults => 'Keine Tankfüllung entspricht den Filtern';
}

// Path: history.calendar
class _TranslationsHistoryCalendarDe implements TranslationsHistoryCalendarFr {
	_TranslationsHistoryCalendarDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get show => 'Kalenderansicht';
	@override String get showList => 'Listenansicht';
	@override String get empty => 'Keine Tankfüllungen in diesem Monat';
}

// Path: period.range
class _TranslationsPeriodRangeDe implements TranslationsPeriodRangeFr {
	_TranslationsPeriodRangeDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get threeMonths => 'über 3 Monate';
	@override String get sixMonths => 'über 6 Monate';
	@override String get oneYear => 'über 1 Jahr';
	@override String get all => 'seit Beginn';
}

// Path: statistics.consumptionChart
class _TranslationsStatisticsConsumptionChartDe implements TranslationsStatisticsConsumptionChartFr {
	_TranslationsStatisticsConsumptionChartDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Verbrauch (L/100km)';
	@override String get fillUp => 'Tankfüllung';
	@override String movingAverage({required Object count}) => 'Durchschnitt über ${count} Tankfüllungen';
}

// Path: statistics.expensesChart
class _TranslationsStatisticsExpensesChartDe implements TranslationsStatisticsExpensesChartFr {
	_TranslationsStatisticsExpensesChartDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Monatliche Ausgaben';
}

// Path: statistics.pricePerLiterChart
class _TranslationsStatisticsPricePerLiterChartDe implements TranslationsStatisticsPricePerLiterChartFr {
	_TranslationsStatisticsPricePerLiterChartDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Literpreis';
}

// Path: statistics.costPerKmChart
class _TranslationsStatisticsCostPerKmChartDe implements TranslationsStatisticsCostPerKmChartFr {
	_TranslationsStatisticsCostPerKmChartDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kosten pro km';
}

// Path: statistics.edit
class _TranslationsStatisticsEditDe implements TranslationsStatisticsEditFr {
	_TranslationsStatisticsEditDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Statistiken bearbeiten';
	@override String get hint => 'Ziehen Sie eine Kachel, um sie zu verschieben.';
	@override String get deleteAllConfirm => 'Alle Kacheln der Seite löschen, auch Ihre Diagramme? Sie können die Standardkacheln wiederherstellen.';
	@override String get done => 'Fertig';
}

// Path: statistics.monthlyComparison
class _TranslationsStatisticsMonthlyComparisonDe implements TranslationsStatisticsMonthlyComparisonFr {
	_TranslationsStatisticsMonthlyComparisonDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Monatsvergleich';
	@override String get subtitle => 'Ausgaben des letzten vollen Monats im Vergleich zum Vorjahr';
	@override String get notEnoughData => 'Noch kein Vergleich: keine Ausgaben in einem der beiden Monate';
}

// Path: statistics.bestWorstFillUp
class _TranslationsStatisticsBestWorstFillUpDe implements TranslationsStatisticsBestWorstFillUpFr {
	_TranslationsStatisticsBestWorstFillUpDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Beste und schlechteste Tankfüllung';
	@override String get best => 'Beste';
	@override String get worst => 'Schlechteste';
	@override String get notEnoughData => 'Für diesen Zeitraum sind mindestens zwei Tankfüllungen nötig';
}

// Path: statistics.chart
class _TranslationsStatisticsChartDe implements TranslationsStatisticsChartFr {
	_TranslationsStatisticsChartDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get add => 'Diagramm hinzufügen';
	@override String get newTitle => 'Neues Diagramm';
	@override String get editTitle => 'Diagramm bearbeiten';
	@override String get preview => 'Vorschau';
	@override String get title => 'Titel';
	@override String get titleHint => 'Z. B. Literpreis';
	@override String get type => 'Typ';
	@override late final _TranslationsStatisticsChartKindDe kind = _TranslationsStatisticsChartKindDe._(_root);
	@override String get data => 'Daten';
	@override String get addSeries => 'Daten hinzufügen';
	@override String get removeSeries => 'Diese Daten entfernen';
	@override String get metric => 'Messwert';
	@override String get aggregation => 'Gruppierung';
	@override String get movingAverage => 'Gleitender Durchschnitt';
	@override String get movingAverageNone => 'Keiner';
	@override String movingAverageCount({required Object count}) => 'Über ${count} Tankfüllungen';
	@override String get style => 'Stil';
	@override late final _TranslationsStatisticsChartStylesDe styles = _TranslationsStatisticsChartStylesDe._(_root);
	@override String get color => 'Farbe';
	@override String get options => 'Optionen';
	@override String get averageLine => 'Durchschnittslinie';
	@override String get yFromZero => 'Vertikale Achse ab 0';
	@override String get trend => 'Trendlinie';
	@override String get separateScale => 'Eigene Skala (rechte Achse)';
	@override String get separateScaleForced => 'Andere Einheit als die ersten Daten';
	@override String get leftAxisName => 'Name der linken Achse';
	@override String get rightAxisName => 'Name der rechten Achse';
	@override String get axisNameHelper => 'Optional: leer = automatischer Name';
	@override String trendLegend({required Object value}) => 'Trend: ${value} / Monat';
	@override String get save => 'Speichern';
	@override String get edit => 'Bearbeiten';
	@override String deleteConfirm({required Object title}) => 'Diagramm „${title}“ löschen?';
	@override String get noCharts => 'Keine Kacheln';
	@override late final _TranslationsStatisticsChartMetricsDe metrics = _TranslationsStatisticsChartMetricsDe._(_root);
	@override late final _TranslationsStatisticsChartAggregationsDe aggregations = _TranslationsStatisticsChartAggregationsDe._(_root);
	@override late final _TranslationsStatisticsChartSeriesLabelDe seriesLabel = _TranslationsStatisticsChartSeriesLabelDe._(_root);
}

// Path: statistics.stationsRanking
class _TranslationsStatisticsStationsRankingDe implements TranslationsStatisticsStationsRankingFr {
	_TranslationsStatisticsStationsRankingDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Günstigste Tankstellen';
	@override String get notEnoughData => 'Für diesen Zeitraum sind mindestens zwei Tankstellen mit Standort und Preis nötig';
	@override String showAll({required Object count}) => 'Alle anzeigen (${count})';
	@override String get showLess => 'Weniger anzeigen';
	@override String fillUps({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(n,
		one: '${n} Tankfüllung',
		other: '${n} Tankfüllungen',
	);
}

// Path: statistics.stationsMap
class _TranslationsStatisticsStationsMapDe implements TranslationsStatisticsStationsMapFr {
	_TranslationsStatisticsStationsMapDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Karte der Tankorte';
	@override String get empty => 'Keine Tankfüllung mit Standort in diesem Zeitraum';
	@override String get offline => 'Die Karte kann offline nicht geladen werden';
	@override String get partiallyOffline => 'Offline: unvollständige Karte';
	@override String get unavailable => 'Die Karte ist derzeit nicht verfügbar';
	@override String get retry => 'Erneut versuchen';
	@override String get open => 'Karte im Vollbild öffnen';
	@override String get averagePrice => 'Durchschnittspreis';
	@override String get lastFillUp => 'Letzte Füllung';
}

// Path: settings.data.csvImport
class _TranslationsSettingsDataCsvImportDe implements TranslationsSettingsDataCsvImportFr {
	_TranslationsSettingsDataCsvImportDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String added({required Object added}) => 'Importierte Tankfüllungen: ${added}';
	@override String addedAndSkipped({required Object added, required Object skipped}) => 'Importierte Tankfüllungen: ${added}. Bereits vorhanden, übersprungen: ${skipped}.';
	@override String get nothingNew => 'Alle Tankfüllungen dieser Datei sind bereits in der App.';
	@override String get noFillUp => 'Diese Datei enthält keine Tankfüllung.';
	@override String get invalidFile => 'Diese Datei ist kein Asek-Export von Tankfüllungen, oder ihre Spalten wurden geändert. Es wurde nichts importiert.';
	@override String invalidLine({required Object line, required Object value}) => 'Zeile ${line} nicht lesbar: „${value}“. Es wurde nichts importiert.';
}

// Path: settings.privacy.sections.0
class _TranslationsSettingsPrivacy$sections$0i0$De implements TranslationsSettingsPrivacy$sections$0i0$Fr {
	_TranslationsSettingsPrivacy$sections$0i0$De._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ihre Daten bleiben auf Ihrem Telefon';
	@override String get text => 'Ihre Tankfüllungen (Datum, Preis, Menge, Strecke, Kilometerstand, Ort) und Ihre Einstellungen werden auf Ihrem Telefon gespeichert. Asek hat kein Konto, keine Werbung und keine Analysewerkzeuge. Die App sendet Ihre Daten nicht an den Entwickler, der keinen Server für ihren Empfang hat.';
}

// Path: settings.privacy.sections.1
class _TranslationsSettingsPrivacy$sections$0i1$De implements TranslationsSettingsPrivacy$sections$0i1$Fr {
	_TranslationsSettingsPrivacy$sections$0i1$De._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ihr Standort';
	@override String get text => 'Der Standort ist freiwillig: Sie können die Adresse selbst eingeben oder den Ort leer lassen. Wenn Sie ihn erlauben, wird er nur gelesen, während das Formular einer Tankfüllung geöffnet ist, um deren Ort auszufüllen, nie im Hintergrund. Sie können diese Berechtigung in den Android-Einstellungen widerrufen.';
}

// Path: settings.privacy.sections.2
class _TranslationsSettingsPrivacy$sections$0i2$De implements TranslationsSettingsPrivacy$sections$0i2$Fr {
	_TranslationsSettingsPrivacy$sections$0i2$De._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Die Adresssuche';
	@override String get text => 'Um eine Adresse zu einem Standort zu finden oder umgekehrt, sendet die App diesen Standort oder diese Adresse an den Adressdienst von Android, der meist von Google bereitgestellt wird und sie nach seinen eigenen Datenschutzregeln verarbeitet.';
}

// Path: settings.privacy.sections.3
class _TranslationsSettingsPrivacy$sections$0i3$De implements TranslationsSettingsPrivacy$sections$0i3$Fr {
	_TranslationsSettingsPrivacy$sections$0i3$De._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Die Karte';
	@override String get text => 'Die Karte der Tankorte wird von den Servern von OpenStreetMap geladen. Wie bei jeder Website erhalten diese Ihre IP-Adresse, den Namen der App und die angezeigten Kartenbereiche, aber nicht die Liste Ihrer Tankfüllungen. Deren Datenschutzerklärung: https://osmfoundation.org/wiki/Privacy_Policy';
}

// Path: settings.privacy.sections.4
class _TranslationsSettingsPrivacy$sections$0i4$De implements TranslationsSettingsPrivacy$sections$0i4$Fr {
	_TranslationsSettingsPrivacy$sections$0i4$De._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Exporte und Sicherungen';
	@override String get text => 'Exportierte Dateien werden an dem von Ihnen gewählten Ort gespeichert. Sie sind nicht verschlüsselt und enthalten die Orte Ihrer Tankfüllungen: Geben Sie sie mit Bedacht weiter. Wenn die Android-Sicherung auf Ihrem Telefon aktiviert ist, kann sie die Daten der App in Ihr Google-Konto kopieren.';
}

// Path: settings.privacy.sections.5
class _TranslationsSettingsPrivacy$sections$0i5$De implements TranslationsSettingsPrivacy$sections$0i5$Fr {
	_TranslationsSettingsPrivacy$sections$0i5$De._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Speicherdauer und Löschung';
	@override String get text => 'Ihre Daten bleiben gespeichert, bis Sie sie löschen: eine Tankfüllung im Verlauf oder alles in den Einstellungen im Abschnitt für Daten. Das Deinstallieren der App löscht sie ebenfalls vom Telefon. Exportierte Dateien und Android-Sicherungen müssen separat gelöscht werden.';
}

// Path: settings.privacy.sections.6
class _TranslationsSettingsPrivacy$sections$0i6$De implements TranslationsSettingsPrivacy$sections$0i6$Fr {
	_TranslationsSettingsPrivacy$sections$0i6$De._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sicherheit';
	@override String get text => 'Die Daten werden im privaten Speicher der App abgelegt, auf den andere Apps keinen Zugriff haben. Die Karte wird über eine verschlüsselte Verbindung (HTTPS) geladen.';
}

// Path: settings.privacy.sections.7
class _TranslationsSettingsPrivacy$sections$0i7$De implements TranslationsSettingsPrivacy$sections$0i7$Fr {
	_TranslationsSettingsPrivacy$sections$0i7$De._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Google Play';
	@override String get text => 'Wenn Sie die App über Google Play installieren, kann Google dem Entwickler je nach den Einstellungen Ihres Telefons Statistiken und Absturzberichte bereitstellen, die Sie nicht identifizieren.';
}

// Path: settings.privacy.sections.8
class _TranslationsSettingsPrivacy$sections$0i8$De implements TranslationsSettingsPrivacy$sections$0i8$Fr {
	_TranslationsSettingsPrivacy$sections$0i8$De._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kontakt und Änderungen';
	@override String get text => 'Der Entwickler von Asek ist Timothee-VIARD auf GitHub. Bei Fragen zu Ihren Daten: https://github.com/Timothee-VIARD/StatisFuel/issues\nDiese Seite ist öffentlich: Schreiben Sie dort keine persönlichen Informationen. Wenn sich diese Erklärung ändert, werden die neue Fassung und ihr Datum hier angezeigt.';
}

// Path: consumption.place.permission
class _TranslationsConsumptionPlacePermissionDe implements TranslationsConsumptionPlacePermissionFr {
	_TranslationsConsumptionPlacePermissionDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Standort verwenden?';
	@override String get text => 'Ihr Standort dient dazu, den Ort der Tankfüllung auszufüllen und auf der Karte anzuzeigen. Er wird nur gelesen, wenn Sie eine Tankfüllung hinzufügen oder bearbeiten, und auf Ihrem Telefon gespeichert. Der Adressdienst von Android erhält ihn, um die Adresse zu finden.\n\nSobald der Zugriff erlaubt ist, wird der Ort bei jeder neuen Tankfüllung automatisch ausgefüllt.';
	@override String get accept => 'Weiter';
	@override String get refuse => 'Nicht jetzt';
}

// Path: statistics.chart.kind
class _TranslationsStatisticsChartKindDe implements TranslationsStatisticsChartKindFr {
	_TranslationsStatisticsChartKindDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get line => 'Linie';
	@override String get bar => 'Balken';
}

// Path: statistics.chart.styles
class _TranslationsStatisticsChartStylesDe implements TranslationsStatisticsChartStylesFr {
	_TranslationsStatisticsChartStylesDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get main => 'Kräftig';
	@override String get light => 'Dezent';
}

// Path: statistics.chart.metrics
class _TranslationsStatisticsChartMetricsDe implements TranslationsStatisticsChartMetricsFr {
	_TranslationsStatisticsChartMetricsDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get litersPer100km => 'Verbrauch';
	@override String get costPerKm => 'Kosten pro km';
	@override String get pricePerLiter => 'Literpreis';
	@override String get totalPrice => 'Ausgaben';
	@override String get liters => 'Menge';
	@override String get distance => 'Strecke';
	@override String get fillUps => 'Anzahl der Tankfüllungen';
}

// Path: statistics.chart.aggregations
class _TranslationsStatisticsChartAggregationsDe implements TranslationsStatisticsChartAggregationsFr {
	_TranslationsStatisticsChartAggregationsDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get perFillUp => 'Pro Tankfüllung';
	@override String get monthlySum => 'Summe pro Monat';
	@override String get monthlyAverage => 'Durchschnitt pro Monat';
}

// Path: statistics.chart.seriesLabel
class _TranslationsStatisticsChartSeriesLabelDe implements TranslationsStatisticsChartSeriesLabelFr {
	_TranslationsStatisticsChartSeriesLabelDe._(this._root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String movingAverage({required Object metric, required Object count}) => '${metric} (Ø ${count} Tankfüllungen)';
	@override String monthlySum({required Object metric}) => '${metric} (Summe/Monat)';
	@override String monthlyAverage({required Object metric}) => '${metric} (Ø/Monat)';
}

/// The flat map containing all translations for locale <de>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsDe {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'app_title' => 'Asek',
			'global.loading' => 'Wird geladen...',
			'global.forms.required' => 'Dieses Feld ist erforderlich',
			'global.forms.invalid' => 'Dieses Feld ist ungültig',
			'global.forms.save' => 'Speichern',
			'global.forms.cancel' => 'Abbrechen',
			'global.forms.success' => 'Erfolgreich gespeichert',
			'global.forms.error' => 'Ein Fehler ist aufgetreten',
			'global.forms.notSpecified' => 'Nicht angegeben',
			'global.date.noDate' => 'Unbekanntes Datum',
			'global.date.formatReadable' => 'd. MMMM yyyy',
			'global.date.monthFormat' => 'MMMM',
			'global.date.monthShortFormat' => 'MMM',
			'global.date.monthYearFormat' => 'MMMM yyyy',
			'global.tiles.restoreDefaults' => 'Standardkacheln wiederherstellen',
			'global.tiles.deleteAll' => 'Alle Kacheln löschen',
			'global.confirm' => 'Bestätigen',
			'global.delete' => 'Löschen',
			'global.deleteAll' => 'Alles löschen',
			'global.yes' => 'Ja',
			'global.no' => 'Nein',
			'global.csv.saveTitle' => 'CSV-Datei speichern',
			'global.csv.exportCancelled' => 'Export abgebrochen',
			'global.csv.importCancelled' => 'Keine Datei ausgewählt',
			'global.loadError' => 'Ihre Tankfüllungen konnten nicht gelesen werden.',
			'global.retry' => 'Erneut versuchen',
			'settings.title' => 'Einstellungen',
			'settings.appearance' => 'Darstellung',
			'settings.changeTheme' => 'Design ändern',
			'settings.themes.system' => 'System',
			'settings.themes.light' => 'Hell',
			'settings.themes.dark' => 'Dunkel',
			'settings.region' => 'Sprache und Region',
			'settings.language' => 'Sprache',
			'settings.dateFormat' => 'Datumsformat',
			'settings.currency' => 'Währung',
			'settings.automatic' => 'Automatisch',
			'settings.automaticValue' => ({required Object value}) => 'Automatisch (${value})',
			'settings.languageHint' => 'Automatisch: Sprache des Telefons.',
			'settings.dateFormatHint' => 'Automatisch: folgt der Sprache.',
			'settings.currencyHint' => 'Automatisch: folgt der Region des Telefons. Bereits erfasste Beträge werden nicht umgerechnet.',
			'settings.data.title' => 'Daten',
			'settings.data.exportProfile' => 'Vollständiges Profil exportieren',
			'settings.data.exportProfileHint' => 'Tankfüllungen, Kacheln und Einstellungen, um nach einer Neuinstallation alles wiederzufinden.',
			'settings.data.importProfile' => 'Profil importieren',
			'settings.data.importProfileHint' => 'Ersetzt alle aktuellen Daten.',
			'settings.data.exportFillUps' => 'Tankfüllungen exportieren',
			'settings.data.exportFillUpsHint' => 'CSV-Datei, lesbar in einer Tabellenkalkulation.',
			'settings.data.importFillUps' => 'Tankfüllungen importieren',
			'settings.data.importFillUpsHint' => 'Fügt die Tankfüllungen einer CSV-Datei zu denen der App hinzu.',
			'settings.data.deleteFillUps' => 'Alle Tankfüllungen löschen',
			'settings.data.deleteFillUpsHint' => 'Kacheln und Einstellungen bleiben erhalten.',
			'settings.data.reset' => 'App zurücksetzen',
			'settings.data.resetHint' => 'Löscht Tankfüllungen, Kacheln und Einstellungen.',
			'settings.data.importConfirm' => ({required Object date, required Object count, required Object current}) => 'Profil vom ${date} mit ${count} Tankfüllungen. Es ersetzt Ihre aktuellen Daten: ${current} Tankfüllungen, Kacheln und Einstellungen.',
			'settings.data.replace' => 'Ersetzen',
			'settings.data.resetConfirm' => 'Alle Tankfüllungen, Kacheln und Einstellungen endgültig löschen? Exportieren Sie am besten vorher Ihr Profil.',
			'settings.data.resetAction' => 'Zurücksetzen',
			'settings.data.profileExported' => 'Profil exportiert',
			'settings.data.profileImported' => 'Profil importiert',
			'settings.data.resetDone' => 'App zurückgesetzt',
			'settings.data.invalidProfile' => 'Diese Datei ist kein gültiges Asek-Profil.',
			'settings.data.newerProfile' => 'Dieses Profil stammt aus einer neueren Version: Aktualisieren Sie die App.',
			'settings.data.csvImport.added' => ({required Object added}) => 'Importierte Tankfüllungen: ${added}',
			'settings.data.csvImport.addedAndSkipped' => ({required Object added, required Object skipped}) => 'Importierte Tankfüllungen: ${added}. Bereits vorhanden, übersprungen: ${skipped}.',
			'settings.data.csvImport.nothingNew' => 'Alle Tankfüllungen dieser Datei sind bereits in der App.',
			'settings.data.csvImport.noFillUp' => 'Diese Datei enthält keine Tankfüllung.',
			'settings.data.csvImport.invalidFile' => 'Diese Datei ist kein Asek-Export von Tankfüllungen, oder ihre Spalten wurden geändert. Es wurde nichts importiert.',
			'settings.data.csvImport.invalidLine' => ({required Object line, required Object value}) => 'Zeile ${line} nicht lesbar: „${value}“. Es wurde nichts importiert.',
			'settings.privacy.section' => 'Datenschutz',
			'settings.privacy.title' => 'Datenschutzerklärung',
			'settings.privacy.hint' => 'Was die App mit Ihren Daten macht.',
			'settings.privacy.updated' => 'Letzte Aktualisierung: 24. Dezember 2026',
			'settings.privacy.sections.0.title' => 'Ihre Daten bleiben auf Ihrem Telefon',
			'settings.privacy.sections.0.text' => 'Ihre Tankfüllungen (Datum, Preis, Menge, Strecke, Kilometerstand, Ort) und Ihre Einstellungen werden auf Ihrem Telefon gespeichert. Asek hat kein Konto, keine Werbung und keine Analysewerkzeuge. Die App sendet Ihre Daten nicht an den Entwickler, der keinen Server für ihren Empfang hat.',
			'settings.privacy.sections.1.title' => 'Ihr Standort',
			'settings.privacy.sections.1.text' => 'Der Standort ist freiwillig: Sie können die Adresse selbst eingeben oder den Ort leer lassen. Wenn Sie ihn erlauben, wird er nur gelesen, während das Formular einer Tankfüllung geöffnet ist, um deren Ort auszufüllen, nie im Hintergrund. Sie können diese Berechtigung in den Android-Einstellungen widerrufen.',
			'settings.privacy.sections.2.title' => 'Die Adresssuche',
			'settings.privacy.sections.2.text' => 'Um eine Adresse zu einem Standort zu finden oder umgekehrt, sendet die App diesen Standort oder diese Adresse an den Adressdienst von Android, der meist von Google bereitgestellt wird und sie nach seinen eigenen Datenschutzregeln verarbeitet.',
			'settings.privacy.sections.3.title' => 'Die Karte',
			'settings.privacy.sections.3.text' => 'Die Karte der Tankorte wird von den Servern von OpenStreetMap geladen. Wie bei jeder Website erhalten diese Ihre IP-Adresse, den Namen der App und die angezeigten Kartenbereiche, aber nicht die Liste Ihrer Tankfüllungen. Deren Datenschutzerklärung: https://osmfoundation.org/wiki/Privacy_Policy',
			'settings.privacy.sections.4.title' => 'Exporte und Sicherungen',
			'settings.privacy.sections.4.text' => 'Exportierte Dateien werden an dem von Ihnen gewählten Ort gespeichert. Sie sind nicht verschlüsselt und enthalten die Orte Ihrer Tankfüllungen: Geben Sie sie mit Bedacht weiter. Wenn die Android-Sicherung auf Ihrem Telefon aktiviert ist, kann sie die Daten der App in Ihr Google-Konto kopieren.',
			'settings.privacy.sections.5.title' => 'Speicherdauer und Löschung',
			'settings.privacy.sections.5.text' => 'Ihre Daten bleiben gespeichert, bis Sie sie löschen: eine Tankfüllung im Verlauf oder alles in den Einstellungen im Abschnitt für Daten. Das Deinstallieren der App löscht sie ebenfalls vom Telefon. Exportierte Dateien und Android-Sicherungen müssen separat gelöscht werden.',
			'settings.privacy.sections.6.title' => 'Sicherheit',
			'settings.privacy.sections.6.text' => 'Die Daten werden im privaten Speicher der App abgelegt, auf den andere Apps keinen Zugriff haben. Die Karte wird über eine verschlüsselte Verbindung (HTTPS) geladen.',
			'settings.privacy.sections.7.title' => 'Google Play',
			'settings.privacy.sections.7.text' => 'Wenn Sie die App über Google Play installieren, kann Google dem Entwickler je nach den Einstellungen Ihres Telefons Statistiken und Absturzberichte bereitstellen, die Sie nicht identifizieren.',
			'settings.privacy.sections.8.title' => 'Kontakt und Änderungen',
			'settings.privacy.sections.8.text' => 'Der Entwickler von Asek ist Timothee-VIARD auf GitHub. Bei Fragen zu Ihren Daten: https://github.com/Timothee-VIARD/StatisFuel/issues\nDiese Seite ist öffentlich: Schreiben Sie dort keine persönlichen Informationen. Wenn sich diese Erklärung ändert, werden die neue Fassung und ihr Datum hier angezeigt.',
			'unit.distance' => 'km',
			'unit.volume' => 'L',
			'unit.litersPer100km' => 'L/100km',
			'unit.fillUps' => 'Tankfüllungen',
			'consumption.warningDeleteAll' => 'Möchten Sie wirklich alle Tankfüllungen löschen?',
			'consumption.noData' => 'Ihre Tankfüllungen erscheinen hier.',
			'consumption.totalPrice' => 'Gesamtpreis',
			'consumption.volume' => 'Menge',
			'consumption.liters' => 'Liter',
			'consumption.distance' => 'Strecke',
			'consumption.mileage' => 'Kilometerstand',
			'consumption.pricePerLiter' => 'Preis/Liter',
			'consumption.modify' => 'Bearbeiten',
			'consumption.place.label' => 'Ort',
			'consumption.place.utiliserMaPositionActuelle' => 'Meinen aktuellen Standort verwenden',
			'consumption.place.hint' => 'Adresse oder Stadt',
			'consumption.place.unavailable' => 'Standort nicht verfügbar, Sie können die Adresse eingeben.',
			'consumption.place.notFound' => 'Adresse nicht gefunden: Sie wird unverändert gespeichert.',
			'consumption.place.permission.title' => 'Standort verwenden?',
			'consumption.place.permission.text' => 'Ihr Standort dient dazu, den Ort der Tankfüllung auszufüllen und auf der Karte anzuzeigen. Er wird nur gelesen, wenn Sie eine Tankfüllung hinzufügen oder bearbeiten, und auf Ihrem Telefon gespeichert. Der Adressdienst von Android erhält ihn, um die Adresse zu finden.\n\nSobald der Zugriff erlaubt ist, wird der Ort bei jeder neuen Tankfüllung automatisch ausgefüllt.',
			'consumption.place.permission.accept' => 'Weiter',
			'consumption.place.permission.refuse' => 'Nicht jetzt',
			'consumption.date' => 'Datum',
			'consumption.newConsumption' => 'Neue Tankfüllung',
			'consumption.form.newTitle' => 'Neue Tankfüllung',
			'consumption.form.editTitle' => 'Tankfüllung bearbeiten',
			'consumption.form.close' => 'Schließen',
			'consumption.form.fuel' => 'Kraftstoff',
			'consumption.form.trip' => 'Fahrt',
			'consumption.form.computed' => 'Berechnet',
			'consumption.form.partialHint' => 'Der Tank wurde nicht ganz gefüllt',
			'consumption.form.partialPending' => 'Der Verbrauch wird bei der nächsten Volltankung berechnet.',
			'consumption.form.partialIncluded' => 'Einschließlich der vorherigen Teilbetankungen',
			'consumption.form.previousMileage' => ({required Object value}) => 'Vorheriger Stand: ${value}',
			'consumption.form.deleteConfirm' => ({required Object date}) => 'Tankfüllung vom ${date} löschen?',
			'consumption.form.discardConfirm' => 'Schließen, ohne die Änderungen zu speichern?',
			'consumption.form.discard' => 'Nicht speichern',
			'consumption.form.saveError' => 'Die Tankfüllung konnte nicht gespeichert werden. Ihre Eingaben sind noch da: Versuchen Sie es erneut.',
			'consumption.incomplete' => 'Unvollständige Tankfüllung',
			'consumption.partial' => 'Teilbetankung',
			'dashboard.title' => 'Übersicht',
			'dashboard.averageConsumption' => 'Ø-Verbrauch',
			'dashboard.averageCostPerKm' => 'Ø-Kosten pro km',
			'dashboard.addConsumption' => 'Tankfüllung hinzufügen',
			'dashboard.lastConsumptionInfo' => 'Infos zur letzten Tankfüllung',
			'dashboard.averageDistanceBetweenFillUps' => 'Ø-Strecke zwischen Tankfüllungen',
			'dashboard.estimatedDistanceBeforeNextFillUp' => 'Geschätzte Strecke bis zur nächsten Tankfüllung',
			'dashboard.distanceDriven' => 'Gefahrene Strecke',
			'dashboard.expense' => 'Ausgaben',
			'dashboard.fillUps' => 'Anzahl der Tankfüllungen',
			'dashboard.date' => 'Datum',
			'dashboard.literPrice' => 'Literpreis',
			'dashboard.volume' => 'Menge',
			'dashboard.cost' => 'Kosten',
			'dashboard.distance' => 'Strecke',
			'dashboard.consumption' => 'Verbrauch',
			'dashboard.quickAction' => 'Schnellaktion',
			'dashboard.info' => 'Information',
			'dashboard.comparedToAverage' => ({required Object period}) => 'im Vergleich zum Durchschnitt ${period}',
			'dashboard.edit.title' => 'Übersicht bearbeiten',
			'dashboard.edit.period' => 'Zeitraum der Kennzahlen',
			'dashboard.edit.done' => 'Fertig',
			'dashboard.edit.deleteAllConfirm' => 'Alle Kacheln der Übersicht löschen? Sie können sie wieder hinzufügen oder die Standardkacheln wiederherstellen.',
			'dashboard.edit.cards' => 'Angezeigte Karten',
			'dashboard.edit.cardsHint' => 'Ziehen Sie eine Karte, um sie zu verschieben.',
			'dashboard.edit.available' => 'Verfügbare Karten',
			'dashboard.edit.allAdded' => 'Alle Karten werden angezeigt.',
			'dashboard.edit.empty' => 'Keine Karte angezeigt',
			'dashboard.edit.add' => 'Karte hinzufügen',
			'dashboard.edit.remove' => 'Karte entfernen',
			'dashboard.edit.expand' => 'Auf zwei Spalten vergrößern',
			'dashboard.edit.shrink' => 'Auf eine Spalte verkleinern',
			'dashboard.welcome.title' => 'Willkommen!',
			'dashboard.welcome.text' => 'Notieren Sie jede Tankfüllung, die App berechnet den Rest.',
			'dashboard.welcome.consumption' => 'Ihr Verbrauch, Tankfüllung für Tankfüllung',
			'dashboard.welcome.costs' => 'Was Sie jeder Kilometer wirklich kostet',
			'dashboard.welcome.privacy' => 'Ihre Tankfüllungen bleiben auf Ihrem Telefon, ohne Konto',
			'dashboard.welcome.addFirst' => 'Erste Tankfüllung hinzufügen',
			'dashboard.welcome.importProfile' => 'Ich habe bereits ein exportiertes Profil',
			'history.title' => 'Verlauf',
			'history.messages.updated' => 'Tankfüllung aktualisiert',
			'history.messages.deleted' => 'Tankfüllung gelöscht',
			'history.messages.deletedAll' => 'Alle Tankfüllungen gelöscht',
			'history.messages.exported' => 'CSV-Export abgeschlossen',
			'history.messages.deleteError' => 'Die Tankfüllung konnte nicht gelöscht werden.',
			'history.filters.title' => 'Filtern',
			'history.filters.allDates' => 'Alle Daten',
			'history.filters.station' => 'Tankstelle',
			'history.filters.showAllStations' => ({required Object count}) => 'Alle ${count} Tankstellen anzeigen',
			'history.filters.reset' => 'Zurücksetzen',
			'history.filters.apply' => ({required Object count}) => 'Ergebnisse anzeigen (${count})',
			'history.filters.results' => ({required Object count, required Object total}) => 'Ergebnisse: ${count} von ${total}',
			'history.filters.noResults' => 'Keine Tankfüllung entspricht den Filtern',
			'history.calendar.show' => 'Kalenderansicht',
			'history.calendar.showList' => 'Listenansicht',
			'history.calendar.empty' => 'Keine Tankfüllungen in diesem Monat',
			'period.threeMonths' => '3 Mon.',
			'period.sixMonths' => '6 Mon.',
			'period.oneYear' => '1 Jahr',
			'period.all' => 'Alle',
			'period.range.threeMonths' => 'über 3 Monate',
			'period.range.sixMonths' => 'über 6 Monate',
			'period.range.oneYear' => 'über 1 Jahr',
			'period.range.all' => 'seit Beginn',
			'statistics.title' => 'Statistiken',
			'statistics.average' => 'Durchschnitt',
			'statistics.noDataForPeriod' => 'Keine Daten für diesen Zeitraum',
			'statistics.consumptionChart.title' => 'Verbrauch (L/100km)',
			'statistics.consumptionChart.fillUp' => 'Tankfüllung',
			'statistics.consumptionChart.movingAverage' => ({required Object count}) => 'Durchschnitt über ${count} Tankfüllungen',
			'statistics.expensesChart.title' => 'Monatliche Ausgaben',
			'statistics.pricePerLiterChart.title' => 'Literpreis',
			'statistics.costPerKmChart.title' => 'Kosten pro km',
			'statistics.edit.title' => 'Statistiken bearbeiten',
			'statistics.edit.hint' => 'Ziehen Sie eine Kachel, um sie zu verschieben.',
			'statistics.edit.deleteAllConfirm' => 'Alle Kacheln der Seite löschen, auch Ihre Diagramme? Sie können die Standardkacheln wiederherstellen.',
			'statistics.edit.done' => 'Fertig',
			'statistics.monthlyComparison.title' => 'Monatsvergleich',
			'statistics.monthlyComparison.subtitle' => 'Ausgaben des letzten vollen Monats im Vergleich zum Vorjahr',
			'statistics.monthlyComparison.notEnoughData' => 'Noch kein Vergleich: keine Ausgaben in einem der beiden Monate',
			'statistics.bestWorstFillUp.title' => 'Beste und schlechteste Tankfüllung',
			'statistics.bestWorstFillUp.best' => 'Beste',
			'statistics.bestWorstFillUp.worst' => 'Schlechteste',
			'statistics.bestWorstFillUp.notEnoughData' => 'Für diesen Zeitraum sind mindestens zwei Tankfüllungen nötig',
			'statistics.chart.add' => 'Diagramm hinzufügen',
			'statistics.chart.newTitle' => 'Neues Diagramm',
			'statistics.chart.editTitle' => 'Diagramm bearbeiten',
			'statistics.chart.preview' => 'Vorschau',
			'statistics.chart.title' => 'Titel',
			'statistics.chart.titleHint' => 'Z. B. Literpreis',
			'statistics.chart.type' => 'Typ',
			'statistics.chart.kind.line' => 'Linie',
			'statistics.chart.kind.bar' => 'Balken',
			'statistics.chart.data' => 'Daten',
			'statistics.chart.addSeries' => 'Daten hinzufügen',
			'statistics.chart.removeSeries' => 'Diese Daten entfernen',
			'statistics.chart.metric' => 'Messwert',
			'statistics.chart.aggregation' => 'Gruppierung',
			'statistics.chart.movingAverage' => 'Gleitender Durchschnitt',
			'statistics.chart.movingAverageNone' => 'Keiner',
			'statistics.chart.movingAverageCount' => ({required Object count}) => 'Über ${count} Tankfüllungen',
			'statistics.chart.style' => 'Stil',
			'statistics.chart.styles.main' => 'Kräftig',
			'statistics.chart.styles.light' => 'Dezent',
			'statistics.chart.color' => 'Farbe',
			'statistics.chart.options' => 'Optionen',
			'statistics.chart.averageLine' => 'Durchschnittslinie',
			'statistics.chart.yFromZero' => 'Vertikale Achse ab 0',
			'statistics.chart.trend' => 'Trendlinie',
			'statistics.chart.separateScale' => 'Eigene Skala (rechte Achse)',
			'statistics.chart.separateScaleForced' => 'Andere Einheit als die ersten Daten',
			'statistics.chart.leftAxisName' => 'Name der linken Achse',
			'statistics.chart.rightAxisName' => 'Name der rechten Achse',
			'statistics.chart.axisNameHelper' => 'Optional: leer = automatischer Name',
			'statistics.chart.trendLegend' => ({required Object value}) => 'Trend: ${value} / Monat',
			'statistics.chart.save' => 'Speichern',
			'statistics.chart.edit' => 'Bearbeiten',
			'statistics.chart.deleteConfirm' => ({required Object title}) => 'Diagramm „${title}“ löschen?',
			'statistics.chart.noCharts' => 'Keine Kacheln',
			'statistics.chart.metrics.litersPer100km' => 'Verbrauch',
			'statistics.chart.metrics.costPerKm' => 'Kosten pro km',
			'statistics.chart.metrics.pricePerLiter' => 'Literpreis',
			'statistics.chart.metrics.totalPrice' => 'Ausgaben',
			'statistics.chart.metrics.liters' => 'Menge',
			'statistics.chart.metrics.distance' => 'Strecke',
			'statistics.chart.metrics.fillUps' => 'Anzahl der Tankfüllungen',
			'statistics.chart.aggregations.perFillUp' => 'Pro Tankfüllung',
			'statistics.chart.aggregations.monthlySum' => 'Summe pro Monat',
			'statistics.chart.aggregations.monthlyAverage' => 'Durchschnitt pro Monat',
			'statistics.chart.seriesLabel.movingAverage' => ({required Object metric, required Object count}) => '${metric} (Ø ${count} Tankfüllungen)',
			'statistics.chart.seriesLabel.monthlySum' => ({required Object metric}) => '${metric} (Summe/Monat)',
			'statistics.chart.seriesLabel.monthlyAverage' => ({required Object metric}) => '${metric} (Ø/Monat)',
			'statistics.stationsRanking.title' => 'Günstigste Tankstellen',
			'statistics.stationsRanking.notEnoughData' => 'Für diesen Zeitraum sind mindestens zwei Tankstellen mit Standort und Preis nötig',
			'statistics.stationsRanking.showAll' => ({required Object count}) => 'Alle anzeigen (${count})',
			'statistics.stationsRanking.showLess' => 'Weniger anzeigen',
			'statistics.stationsRanking.fillUps' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(n, one: '${n} Tankfüllung', other: '${n} Tankfüllungen', ), 
			'statistics.stationsMap.title' => 'Karte der Tankorte',
			'statistics.stationsMap.empty' => 'Keine Tankfüllung mit Standort in diesem Zeitraum',
			'statistics.stationsMap.offline' => 'Die Karte kann offline nicht geladen werden',
			'statistics.stationsMap.partiallyOffline' => 'Offline: unvollständige Karte',
			'statistics.stationsMap.unavailable' => 'Die Karte ist derzeit nicht verfügbar',
			'statistics.stationsMap.retry' => 'Erneut versuchen',
			'statistics.stationsMap.open' => 'Karte im Vollbild öffnen',
			'statistics.stationsMap.averagePrice' => 'Durchschnittspreis',
			'statistics.stationsMap.lastFillUp' => 'Letzte Füllung',
			'statistics.noFillUp' => 'Ihre Statistiken erscheinen hier nach der ersten Tankfüllung.',
			_ => null,
		};
	}
}
