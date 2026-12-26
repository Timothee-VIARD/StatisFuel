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
class TranslationsIt with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsIt({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.it,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <it>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	late final TranslationsIt _root = this; // ignore: unused_field

	@override 
	TranslationsIt $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsIt(meta: meta ?? this.$meta);

	// Translations
	@override String get app_title => 'Asek';
	@override late final _TranslationsGlobalIt global = _TranslationsGlobalIt._(_root);
	@override late final _TranslationsSettingsIt settings = _TranslationsSettingsIt._(_root);
	@override late final _TranslationsUnitIt unit = _TranslationsUnitIt._(_root);
	@override late final _TranslationsConsumptionIt consumption = _TranslationsConsumptionIt._(_root);
	@override late final _TranslationsDashboardIt dashboard = _TranslationsDashboardIt._(_root);
	@override late final _TranslationsHistoryIt history = _TranslationsHistoryIt._(_root);
	@override late final _TranslationsPeriodIt period = _TranslationsPeriodIt._(_root);
	@override late final _TranslationsStatisticsIt statistics = _TranslationsStatisticsIt._(_root);
}

// Path: global
class _TranslationsGlobalIt implements TranslationsGlobalFr {
	_TranslationsGlobalIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get loading => 'Caricamento...';
	@override late final _TranslationsGlobalFormsIt forms = _TranslationsGlobalFormsIt._(_root);
	@override late final _TranslationsGlobalDateIt date = _TranslationsGlobalDateIt._(_root);
	@override late final _TranslationsGlobalTilesIt tiles = _TranslationsGlobalTilesIt._(_root);
	@override String get confirm => 'Conferma';
	@override String get delete => 'Elimina';
	@override String get deleteAll => 'Elimina tutto';
	@override String get yes => 'Sì';
	@override String get no => 'No';
	@override late final _TranslationsGlobalCsvIt csv = _TranslationsGlobalCsvIt._(_root);
	@override String get loadError => 'Impossibile leggere i tuoi rifornimenti.';
	@override String get retry => 'Riprova';
}

// Path: settings
class _TranslationsSettingsIt implements TranslationsSettingsFr {
	_TranslationsSettingsIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Impostazioni';
	@override String get appearance => 'Aspetto';
	@override String get changeTheme => 'Cambia tema';
	@override late final _TranslationsSettingsThemesIt themes = _TranslationsSettingsThemesIt._(_root);
	@override String get region => 'Lingua e regione';
	@override String get language => 'Lingua';
	@override String get dateFormat => 'Formato della data';
	@override String get currency => 'Valuta';
	@override String get automatic => 'Automatico';
	@override String automaticValue({required Object value}) => 'Automatico (${value})';
	@override String get languageHint => 'Automatico: lingua del telefono.';
	@override String get dateFormatHint => 'Automatico: segue la lingua.';
	@override String get currencyHint => 'Automatico: segue la regione del telefono. Gli importi già inseriti non vengono convertiti.';
	@override late final _TranslationsSettingsDataIt data = _TranslationsSettingsDataIt._(_root);
	@override late final _TranslationsSettingsPrivacyIt privacy = _TranslationsSettingsPrivacyIt._(_root);
}

// Path: unit
class _TranslationsUnitIt implements TranslationsUnitFr {
	_TranslationsUnitIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get distance => 'km';
	@override String get volume => 'L';
	@override String get litersPer100km => 'L/100km';
	@override String get fillUps => 'rifornimenti';
}

// Path: consumption
class _TranslationsConsumptionIt implements TranslationsConsumptionFr {
	_TranslationsConsumptionIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get warningDeleteAll => 'Vuoi davvero eliminare tutti i rifornimenti?';
	@override String get noData => 'I tuoi rifornimenti appariranno qui.';
	@override String get totalPrice => 'Prezzo totale';
	@override String get volume => 'Volume';
	@override String get liters => 'Litri';
	@override String get distance => 'Distanza';
	@override String get mileage => 'Chilometraggio';
	@override String get pricePerLiter => 'Prezzo/Litro';
	@override String get modify => 'Modifica';
	@override late final _TranslationsConsumptionPlaceIt place = _TranslationsConsumptionPlaceIt._(_root);
	@override String get date => 'Data';
	@override String get newConsumption => 'Nuovo rifornimento';
	@override late final _TranslationsConsumptionFormIt form = _TranslationsConsumptionFormIt._(_root);
	@override String get incomplete => 'Rifornimento incompleto';
	@override String get partial => 'Rifornimento parziale';
}

// Path: dashboard
class _TranslationsDashboardIt implements TranslationsDashboardFr {
	_TranslationsDashboardIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Dashboard';
	@override String get averageConsumption => 'Consumo medio';
	@override String get averageCostPerKm => 'Costo medio per km';
	@override String get addConsumption => 'Aggiungi un rifornimento';
	@override String get lastConsumptionInfo => 'Dati dell\'ultimo rifornimento';
	@override String get averageDistanceBetweenFillUps => 'Distanza media tra i rifornimenti';
	@override String get estimatedDistanceBeforeNextFillUp => 'Distanza stimata fino al prossimo rifornimento';
	@override String get distanceDriven => 'Distanza percorsa';
	@override String get expense => 'Spesa';
	@override String get fillUps => 'Numero di rifornimenti';
	@override String get date => 'Data';
	@override String get literPrice => 'Prezzo al litro';
	@override String get volume => 'Volume';
	@override String get cost => 'Costo';
	@override String get distance => 'Distanza';
	@override String get consumption => 'Consumo';
	@override String get quickAction => 'Azione rapida';
	@override String get info => 'Informazioni';
	@override String comparedToAverage({required Object period}) => 'rispetto alla media ${period}';
	@override late final _TranslationsDashboardEditIt edit = _TranslationsDashboardEditIt._(_root);
	@override late final _TranslationsDashboardWelcomeIt welcome = _TranslationsDashboardWelcomeIt._(_root);
}

// Path: history
class _TranslationsHistoryIt implements TranslationsHistoryFr {
	_TranslationsHistoryIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Cronologia';
	@override late final _TranslationsHistoryMessagesIt messages = _TranslationsHistoryMessagesIt._(_root);
	@override late final _TranslationsHistoryFiltersIt filters = _TranslationsHistoryFiltersIt._(_root);
	@override late final _TranslationsHistoryCalendarIt calendar = _TranslationsHistoryCalendarIt._(_root);
}

// Path: period
class _TranslationsPeriodIt implements TranslationsPeriodFr {
	_TranslationsPeriodIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get threeMonths => '3 mesi';
	@override String get sixMonths => '6 mesi';
	@override String get oneYear => '1 anno';
	@override String get all => 'Tutto';
	@override late final _TranslationsPeriodRangeIt range = _TranslationsPeriodRangeIt._(_root);
}

// Path: statistics
class _TranslationsStatisticsIt implements TranslationsStatisticsFr {
	_TranslationsStatisticsIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Statistiche';
	@override String get average => 'Media';
	@override String get noDataForPeriod => 'Nessun dato per questo periodo';
	@override late final _TranslationsStatisticsConsumptionChartIt consumptionChart = _TranslationsStatisticsConsumptionChartIt._(_root);
	@override late final _TranslationsStatisticsExpensesChartIt expensesChart = _TranslationsStatisticsExpensesChartIt._(_root);
	@override late final _TranslationsStatisticsPricePerLiterChartIt pricePerLiterChart = _TranslationsStatisticsPricePerLiterChartIt._(_root);
	@override late final _TranslationsStatisticsCostPerKmChartIt costPerKmChart = _TranslationsStatisticsCostPerKmChartIt._(_root);
	@override late final _TranslationsStatisticsEditIt edit = _TranslationsStatisticsEditIt._(_root);
	@override late final _TranslationsStatisticsMonthlyComparisonIt monthlyComparison = _TranslationsStatisticsMonthlyComparisonIt._(_root);
	@override late final _TranslationsStatisticsBestWorstFillUpIt bestWorstFillUp = _TranslationsStatisticsBestWorstFillUpIt._(_root);
	@override late final _TranslationsStatisticsChartIt chart = _TranslationsStatisticsChartIt._(_root);
	@override late final _TranslationsStatisticsStationsRankingIt stationsRanking = _TranslationsStatisticsStationsRankingIt._(_root);
	@override late final _TranslationsStatisticsStationsMapIt stationsMap = _TranslationsStatisticsStationsMapIt._(_root);
	@override String get noFillUp => 'Le tue statistiche appariranno qui dopo il primo rifornimento.';
}

// Path: global.forms
class _TranslationsGlobalFormsIt implements TranslationsGlobalFormsFr {
	_TranslationsGlobalFormsIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get required => 'Questo campo è obbligatorio';
	@override String get invalid => 'Questo campo non è valido';
	@override String get save => 'Salva';
	@override String get cancel => 'Annulla';
	@override String get success => 'Salvataggio riuscito';
	@override String get error => 'Si è verificato un errore';
	@override String get notSpecified => 'Non specificato';
}

// Path: global.date
class _TranslationsGlobalDateIt implements TranslationsGlobalDateFr {
	_TranslationsGlobalDateIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get noDate => 'Data sconosciuta';
	@override String get formatReadable => 'd MMMM yyyy';
	@override String get monthFormat => 'MMMM';
	@override String get monthShortFormat => 'MMM';
	@override String get monthYearFormat => 'MMMM yyyy';
}

// Path: global.tiles
class _TranslationsGlobalTilesIt implements TranslationsGlobalTilesFr {
	_TranslationsGlobalTilesIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get restoreDefaults => 'Ripristina i riquadri predefiniti';
	@override String get deleteAll => 'Elimina tutti i riquadri';
}

// Path: global.csv
class _TranslationsGlobalCsvIt implements TranslationsGlobalCsvFr {
	_TranslationsGlobalCsvIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get saveTitle => 'Salva il file CSV';
	@override String get exportCancelled => 'Esportazione annullata';
	@override String get importCancelled => 'Nessun file selezionato';
}

// Path: settings.themes
class _TranslationsSettingsThemesIt implements TranslationsSettingsThemesFr {
	_TranslationsSettingsThemesIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get system => 'Sistema';
	@override String get light => 'Chiaro';
	@override String get dark => 'Scuro';
}

// Path: settings.data
class _TranslationsSettingsDataIt implements TranslationsSettingsDataFr {
	_TranslationsSettingsDataIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Dati';
	@override String get exportProfile => 'Esporta il profilo completo';
	@override String get exportProfileHint => 'Rifornimenti, riquadri e impostazioni, per ritrovare tutto dopo una reinstallazione.';
	@override String get importProfile => 'Importa un profilo';
	@override String get importProfileHint => 'Sostituisce tutti i dati attuali.';
	@override String get exportFillUps => 'Esporta i rifornimenti';
	@override String get exportFillUpsHint => 'File CSV, leggibile in un foglio di calcolo.';
	@override String get importFillUps => 'Importa rifornimenti';
	@override String get importFillUpsHint => 'Aggiunge i rifornimenti di un file CSV a quelli dell\'app.';
	@override String get deleteFillUps => 'Elimina tutti i rifornimenti';
	@override String get deleteFillUpsHint => 'Mantiene i riquadri e le impostazioni.';
	@override String get reset => 'Reimposta l\'app';
	@override String get resetHint => 'Cancella i rifornimenti, i riquadri e le impostazioni.';
	@override String importConfirm({required Object date, required Object count, required Object current}) => 'Profilo del ${date}, con ${count} rifornimenti. Sostituirà i tuoi dati attuali: ${current} rifornimenti, riquadri e impostazioni.';
	@override String get replace => 'Sostituisci';
	@override String get resetConfirm => 'Cancellare definitivamente tutti i rifornimenti, i riquadri e le impostazioni? Ricordati di esportare prima il profilo.';
	@override String get resetAction => 'Reimposta';
	@override String get profileExported => 'Profilo esportato';
	@override String get profileImported => 'Profilo importato';
	@override String get resetDone => 'App reimpostata';
	@override String get invalidProfile => 'Questo file non è un profilo Asek valido.';
	@override String get newerProfile => 'Questo profilo proviene da una versione più recente: aggiorna l\'app.';
	@override late final _TranslationsSettingsDataCsvImportIt csvImport = _TranslationsSettingsDataCsvImportIt._(_root);
}

// Path: settings.privacy
class _TranslationsSettingsPrivacyIt implements TranslationsSettingsPrivacyFr {
	_TranslationsSettingsPrivacyIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get section => 'Privacy';
	@override String get title => 'Informativa sulla privacy';
	@override String get hint => 'Che cosa fa l\'app con i tuoi dati.';
	@override String get updated => 'Ultimo aggiornamento: 24 dicembre 2026';
	@override List<dynamic> get sections => [
		_TranslationsSettingsPrivacy$sections$0i0$It._(_root),
		_TranslationsSettingsPrivacy$sections$0i1$It._(_root),
		_TranslationsSettingsPrivacy$sections$0i2$It._(_root),
		_TranslationsSettingsPrivacy$sections$0i3$It._(_root),
		_TranslationsSettingsPrivacy$sections$0i4$It._(_root),
		_TranslationsSettingsPrivacy$sections$0i5$It._(_root),
		_TranslationsSettingsPrivacy$sections$0i6$It._(_root),
		_TranslationsSettingsPrivacy$sections$0i7$It._(_root),
		_TranslationsSettingsPrivacy$sections$0i8$It._(_root),
	];
}

// Path: consumption.place
class _TranslationsConsumptionPlaceIt implements TranslationsConsumptionPlaceFr {
	_TranslationsConsumptionPlaceIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get label => 'Luogo';
	@override String get utiliserMaPositionActuelle => 'Usa la mia posizione attuale';
	@override String get hint => 'Indirizzo o città';
	@override String get unavailable => 'Posizione non disponibile, puoi inserire l\'indirizzo.';
	@override String get notFound => 'Indirizzo non trovato: verrà salvato così com\'è.';
	@override late final _TranslationsConsumptionPlacePermissionIt permission = _TranslationsConsumptionPlacePermissionIt._(_root);
}

// Path: consumption.form
class _TranslationsConsumptionFormIt implements TranslationsConsumptionFormFr {
	_TranslationsConsumptionFormIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get newTitle => 'Nuovo rifornimento';
	@override String get editTitle => 'Modifica rifornimento';
	@override String get close => 'Chiudi';
	@override String get fuel => 'Carburante';
	@override String get trip => 'Tragitto';
	@override String get computed => 'Calcolato';
	@override String get partialHint => 'Il serbatoio non è stato riempito del tutto';
	@override String get partialPending => 'Il consumo sarà calcolato al prossimo pieno.';
	@override String get partialIncluded => 'Include i rifornimenti parziali precedenti';
	@override String previousMileage({required Object value}) => 'Lettura precedente: ${value}';
	@override String deleteConfirm({required Object date}) => 'Eliminare il rifornimento del ${date}?';
	@override String get discardConfirm => 'Chiudere senza salvare le modifiche?';
	@override String get discard => 'Non salvare';
	@override String get saveError => 'Impossibile salvare il rifornimento. I dati inseriti sono ancora qui: riprova.';
}

// Path: dashboard.edit
class _TranslationsDashboardEditIt implements TranslationsDashboardEditFr {
	_TranslationsDashboardEditIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Modifica la dashboard';
	@override String get period => 'Periodo delle metriche';
	@override String get done => 'Fine';
	@override String get deleteAllConfirm => 'Eliminare tutti i riquadri della dashboard? Potrai aggiungerli di nuovo o ripristinare quelli predefiniti.';
	@override String get cards => 'Schede visualizzate';
	@override String get cardsHint => 'Trascina una scheda per spostarla.';
	@override String get available => 'Schede da aggiungere';
	@override String get allAdded => 'Tutte le schede sono visualizzate.';
	@override String get empty => 'Nessuna scheda visualizzata';
	@override String get add => 'Aggiungi la scheda';
	@override String get remove => 'Rimuovi la scheda';
	@override String get expand => 'Espandi a due colonne';
	@override String get shrink => 'Riduci a una colonna';
}

// Path: dashboard.welcome
class _TranslationsDashboardWelcomeIt implements TranslationsDashboardWelcomeFr {
	_TranslationsDashboardWelcomeIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ti diamo il benvenuto!';
	@override String get text => 'Annota ogni rifornimento, l\'app calcola il resto.';
	@override String get consumption => 'I tuoi consumi, rifornimento dopo rifornimento';
	@override String get costs => 'Quanto ti costa davvero ogni chilometro';
	@override String get privacy => 'I tuoi rifornimenti restano sul tuo telefono, senza account';
	@override String get addFirst => 'Aggiungi il mio primo rifornimento';
	@override String get importProfile => 'Ho già un profilo esportato';
}

// Path: history.messages
class _TranslationsHistoryMessagesIt implements TranslationsHistoryMessagesFr {
	_TranslationsHistoryMessagesIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get updated => 'Rifornimento aggiornato';
	@override String get deleted => 'Rifornimento eliminato';
	@override String get deletedAll => 'Tutti i rifornimenti eliminati';
	@override String get exported => 'Esportazione CSV completata';
	@override String get deleteError => 'Impossibile eliminare il rifornimento.';
}

// Path: history.filters
class _TranslationsHistoryFiltersIt implements TranslationsHistoryFiltersFr {
	_TranslationsHistoryFiltersIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Filtra';
	@override String get allDates => 'Tutte le date';
	@override String get station => 'Stazione';
	@override String showAllStations({required Object count}) => 'Mostra le ${count} stazioni';
	@override String get reset => 'Reimposta';
	@override String apply({required Object count}) => 'Mostra risultati (${count})';
	@override String results({required Object count, required Object total}) => 'Risultati: ${count} su ${total}';
	@override String get noResults => 'Nessun rifornimento corrisponde ai filtri';
}

// Path: history.calendar
class _TranslationsHistoryCalendarIt implements TranslationsHistoryCalendarFr {
	_TranslationsHistoryCalendarIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get show => 'Vista calendario';
	@override String get showList => 'Vista elenco';
	@override String get empty => 'Nessun rifornimento in questo mese';
}

// Path: period.range
class _TranslationsPeriodRangeIt implements TranslationsPeriodRangeFr {
	_TranslationsPeriodRangeIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get threeMonths => 'su 3 mesi';
	@override String get sixMonths => 'su 6 mesi';
	@override String get oneYear => 'su 1 anno';
	@override String get all => 'dall\'inizio';
}

// Path: statistics.consumptionChart
class _TranslationsStatisticsConsumptionChartIt implements TranslationsStatisticsConsumptionChartFr {
	_TranslationsStatisticsConsumptionChartIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Consumo (L/100km)';
	@override String get fillUp => 'Rifornimento';
	@override String movingAverage({required Object count}) => 'Media su ${count} rifornimenti';
}

// Path: statistics.expensesChart
class _TranslationsStatisticsExpensesChartIt implements TranslationsStatisticsExpensesChartFr {
	_TranslationsStatisticsExpensesChartIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Spese mensili';
}

// Path: statistics.pricePerLiterChart
class _TranslationsStatisticsPricePerLiterChartIt implements TranslationsStatisticsPricePerLiterChartFr {
	_TranslationsStatisticsPricePerLiterChartIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Prezzo al litro';
}

// Path: statistics.costPerKmChart
class _TranslationsStatisticsCostPerKmChartIt implements TranslationsStatisticsCostPerKmChartFr {
	_TranslationsStatisticsCostPerKmChartIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Costo per km';
}

// Path: statistics.edit
class _TranslationsStatisticsEditIt implements TranslationsStatisticsEditFr {
	_TranslationsStatisticsEditIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Modifica le statistiche';
	@override String get hint => 'Trascina un riquadro per spostarlo.';
	@override String get deleteAllConfirm => 'Eliminare tutti i riquadri della pagina, compresi i tuoi grafici? Potrai ripristinare i riquadri predefiniti.';
	@override String get done => 'Fine';
}

// Path: statistics.monthlyComparison
class _TranslationsStatisticsMonthlyComparisonIt implements TranslationsStatisticsMonthlyComparisonFr {
	_TranslationsStatisticsMonthlyComparisonIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Confronto mensile';
	@override String get subtitle => 'Spesa dell\'ultimo mese completo, rispetto all\'anno precedente';
	@override String get notEnoughData => 'Ancora nessun confronto: nessuna spesa in uno dei due mesi';
}

// Path: statistics.bestWorstFillUp
class _TranslationsStatisticsBestWorstFillUpIt implements TranslationsStatisticsBestWorstFillUpFr {
	_TranslationsStatisticsBestWorstFillUpIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Miglior e peggior rifornimento';
	@override String get best => 'Migliore';
	@override String get worst => 'Peggiore';
	@override String get notEnoughData => 'Servono almeno due rifornimenti in questo periodo';
}

// Path: statistics.chart
class _TranslationsStatisticsChartIt implements TranslationsStatisticsChartFr {
	_TranslationsStatisticsChartIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get add => 'Aggiungi un grafico';
	@override String get newTitle => 'Nuovo grafico';
	@override String get editTitle => 'Modifica grafico';
	@override String get preview => 'Anteprima';
	@override String get title => 'Titolo';
	@override String get titleHint => 'Es.: Prezzo al litro';
	@override String get type => 'Tipo';
	@override late final _TranslationsStatisticsChartKindIt kind = _TranslationsStatisticsChartKindIt._(_root);
	@override String get data => 'Dati';
	@override String get addSeries => 'Aggiungi un dato';
	@override String get removeSeries => 'Rimuovi questo dato';
	@override String get metric => 'Dato';
	@override String get aggregation => 'Raggruppamento';
	@override String get movingAverage => 'Media mobile';
	@override String get movingAverageNone => 'Nessuna';
	@override String movingAverageCount({required Object count}) => 'Su ${count} rifornimenti';
	@override String get style => 'Stile';
	@override late final _TranslationsStatisticsChartStylesIt styles = _TranslationsStatisticsChartStylesIt._(_root);
	@override String get color => 'Colore';
	@override String get options => 'Opzioni';
	@override String get averageLine => 'Linea della media';
	@override String get yFromZero => 'Asse verticale a partire da 0';
	@override String get trend => 'Linea di tendenza';
	@override String get separateScale => 'Scala separata (asse destro)';
	@override String get separateScaleForced => 'Unità diversa dal primo dato';
	@override String get leftAxisName => 'Nome dell\'asse sinistro';
	@override String get rightAxisName => 'Nome dell\'asse destro';
	@override String get axisNameHelper => 'Facoltativo: nome automatico se vuoto';
	@override String trendLegend({required Object value}) => 'Tendenza: ${value} / mese';
	@override String get save => 'Salva';
	@override String get edit => 'Modifica';
	@override String deleteConfirm({required Object title}) => 'Eliminare il grafico «${title}»?';
	@override String get noCharts => 'Nessun riquadro';
	@override late final _TranslationsStatisticsChartMetricsIt metrics = _TranslationsStatisticsChartMetricsIt._(_root);
	@override late final _TranslationsStatisticsChartAggregationsIt aggregations = _TranslationsStatisticsChartAggregationsIt._(_root);
	@override late final _TranslationsStatisticsChartSeriesLabelIt seriesLabel = _TranslationsStatisticsChartSeriesLabelIt._(_root);
}

// Path: statistics.stationsRanking
class _TranslationsStatisticsStationsRankingIt implements TranslationsStatisticsStationsRankingFr {
	_TranslationsStatisticsStationsRankingIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Distributori più economici';
	@override String get notEnoughData => 'Servono almeno due distributori localizzati con un prezzo in questo periodo';
	@override String showAll({required Object count}) => 'Mostra tutto (${count})';
	@override String get showLess => 'Mostra meno';
	@override String fillUps({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(n,
		one: '${n} rifornimento',
		other: '${n} rifornimenti',
	);
}

// Path: statistics.stationsMap
class _TranslationsStatisticsStationsMapIt implements TranslationsStatisticsStationsMapFr {
	_TranslationsStatisticsStationsMapIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mappa dei rifornimenti';
	@override String get empty => 'Nessun rifornimento con posizione in questo periodo';
	@override String get offline => 'Impossibile caricare la mappa offline';
	@override String get partiallyOffline => 'Offline: mappa incompleta';
	@override String get unavailable => 'La mappa non è al momento disponibile';
	@override String get retry => 'Riprova';
	@override String get open => 'Apri la mappa a schermo intero';
	@override String get averagePrice => 'Prezzo medio';
	@override String get lastFillUp => 'Ultimo rifornimento';
}

// Path: settings.data.csvImport
class _TranslationsSettingsDataCsvImportIt implements TranslationsSettingsDataCsvImportFr {
	_TranslationsSettingsDataCsvImportIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String added({required Object added}) => 'Rifornimenti importati: ${added}';
	@override String addedAndSkipped({required Object added, required Object skipped}) => 'Rifornimenti importati: ${added}. Già presenti, ignorati: ${skipped}.';
	@override String get nothingNew => 'Tutti i rifornimenti di questo file sono già nell\'app.';
	@override String get noFillUp => 'Questo file non contiene alcun rifornimento.';
	@override String get invalidFile => 'Questo file non è un\'esportazione di rifornimenti di Asek, o le sue colonne sono cambiate. Non è stato importato nulla.';
	@override String invalidLine({required Object line, required Object value}) => 'Riga ${line} illeggibile: «${value}». Non è stato importato nulla.';
}

// Path: settings.privacy.sections.0
class _TranslationsSettingsPrivacy$sections$0i0$It implements TranslationsSettingsPrivacy$sections$0i0$Fr {
	_TranslationsSettingsPrivacy$sections$0i0$It._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'I tuoi dati restano sul tuo telefono';
	@override String get text => 'I tuoi rifornimenti (data, prezzo, volume, distanza, chilometraggio, luogo) e le tue impostazioni sono salvati sul tuo telefono. Asek non ha account, pubblicità né strumenti di analisi. L\'app non invia i tuoi dati allo sviluppatore, che non ha alcun server per riceverli.';
}

// Path: settings.privacy.sections.1
class _TranslationsSettingsPrivacy$sections$0i1$It implements TranslationsSettingsPrivacy$sections$0i1$Fr {
	_TranslationsSettingsPrivacy$sections$0i1$It._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'La tua posizione';
	@override String get text => 'La posizione è facoltativa: puoi scrivere l\'indirizzo o lasciare vuoto il luogo. Se la consenti, viene letta solo mentre il modulo di un rifornimento è aperto, per compilarne il luogo, mai in background. Puoi revocare questa autorizzazione nelle impostazioni di Android.';
}

// Path: settings.privacy.sections.2
class _TranslationsSettingsPrivacy$sections$0i2$It implements TranslationsSettingsPrivacy$sections$0i2$Fr {
	_TranslationsSettingsPrivacy$sections$0i2$It._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'La ricerca degli indirizzi';
	@override String get text => 'Per trovare un indirizzo a partire da una posizione, o viceversa, l\'app invia quella posizione o quell\'indirizzo al servizio di indirizzi di Android, di solito fornito da Google, che li tratta secondo la propria informativa sulla privacy.';
}

// Path: settings.privacy.sections.3
class _TranslationsSettingsPrivacy$sections$0i3$It implements TranslationsSettingsPrivacy$sections$0i3$Fr {
	_TranslationsSettingsPrivacy$sections$0i3$It._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'La mappa';
	@override String get text => 'La mappa dei rifornimenti viene scaricata dai server di OpenStreetMap. Come per qualsiasi sito web, questi ricevono il tuo indirizzo IP, il nome dell\'app e le zone della mappa visualizzate, ma non l\'elenco dei tuoi rifornimenti. La loro informativa: https://osmfoundation.org/wiki/Privacy_Policy';
}

// Path: settings.privacy.sections.4
class _TranslationsSettingsPrivacy$sections$0i4$It implements TranslationsSettingsPrivacy$sections$0i4$Fr {
	_TranslationsSettingsPrivacy$sections$0i4$It._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Esportazioni e backup';
	@override String get text => 'I file che esporti vengono salvati dove scegli tu. Non sono cifrati e contengono i luoghi dei tuoi rifornimenti: condividili con prudenza. Se il backup di Android è attivo sul tuo telefono, può copiare i dati dell\'app nel tuo account Google.';
}

// Path: settings.privacy.sections.5
class _TranslationsSettingsPrivacy$sections$0i5$It implements TranslationsSettingsPrivacy$sections$0i5$Fr {
	_TranslationsSettingsPrivacy$sections$0i5$It._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Conservazione ed eliminazione';
	@override String get text => 'I tuoi dati sono conservati finché non li elimini: un rifornimento dalla cronologia, oppure tutto dalle impostazioni, nella sezione dei dati. Anche disinstallare l\'app li cancella dal telefono. I file esportati e i backup di Android vanno eliminati separatamente.';
}

// Path: settings.privacy.sections.6
class _TranslationsSettingsPrivacy$sections$0i6$It implements TranslationsSettingsPrivacy$sections$0i6$Fr {
	_TranslationsSettingsPrivacy$sections$0i6$It._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sicurezza';
	@override String get text => 'I dati sono salvati nello spazio privato dell\'app, a cui le altre app non hanno accesso. La mappa viene scaricata tramite una connessione cifrata (HTTPS).';
}

// Path: settings.privacy.sections.7
class _TranslationsSettingsPrivacy$sections$0i7$It implements TranslationsSettingsPrivacy$sections$0i7$Fr {
	_TranslationsSettingsPrivacy$sections$0i7$It._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Google Play';
	@override String get text => 'Se installi l\'app da Google Play, Google può fornire allo sviluppatore statistiche e segnalazioni di arresti anomali che non ti identificano, in base alle impostazioni del tuo telefono.';
}

// Path: settings.privacy.sections.8
class _TranslationsSettingsPrivacy$sections$0i8$It implements TranslationsSettingsPrivacy$sections$0i8$Fr {
	_TranslationsSettingsPrivacy$sections$0i8$It._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Contatti e modifiche';
	@override String get text => 'Lo sviluppatore di Asek è Timothee-VIARD su GitHub. Per qualsiasi domanda sui tuoi dati: https://github.com/Timothee-VIARD/StatisFuel/issues\nQuella pagina è pubblica: non scriverci informazioni personali. Se questa informativa cambia, la nuova versione e la sua data saranno mostrate qui.';
}

// Path: consumption.place.permission
class _TranslationsConsumptionPlacePermissionIt implements TranslationsConsumptionPlacePermissionFr {
	_TranslationsConsumptionPlacePermissionIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Usare la tua posizione?';
	@override String get text => 'La tua posizione serve a compilare il luogo del rifornimento e a mostrarlo sulla mappa. Viene letta solo quando aggiungi o modifichi un rifornimento, e salvata sul tuo telefono. Il servizio di indirizzi di Android la riceve per trovare l\'indirizzo.\n\nUna volta consentito l\'accesso, il luogo si compilerà da solo a ogni nuovo rifornimento.';
	@override String get accept => 'Continua';
	@override String get refuse => 'Non ora';
}

// Path: statistics.chart.kind
class _TranslationsStatisticsChartKindIt implements TranslationsStatisticsChartKindFr {
	_TranslationsStatisticsChartKindIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get line => 'Linea';
	@override String get bar => 'Barre';
}

// Path: statistics.chart.styles
class _TranslationsStatisticsChartStylesIt implements TranslationsStatisticsChartStylesFr {
	_TranslationsStatisticsChartStylesIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get main => 'Principale';
	@override String get light => 'Discreto';
}

// Path: statistics.chart.metrics
class _TranslationsStatisticsChartMetricsIt implements TranslationsStatisticsChartMetricsFr {
	_TranslationsStatisticsChartMetricsIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get litersPer100km => 'Consumo';
	@override String get costPerKm => 'Costo per km';
	@override String get pricePerLiter => 'Prezzo al litro';
	@override String get totalPrice => 'Spesa';
	@override String get liters => 'Volume';
	@override String get distance => 'Distanza';
	@override String get fillUps => 'Numero di rifornimenti';
}

// Path: statistics.chart.aggregations
class _TranslationsStatisticsChartAggregationsIt implements TranslationsStatisticsChartAggregationsFr {
	_TranslationsStatisticsChartAggregationsIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get perFillUp => 'Per rifornimento';
	@override String get monthlySum => 'Totale mensile';
	@override String get monthlyAverage => 'Media mensile';
}

// Path: statistics.chart.seriesLabel
class _TranslationsStatisticsChartSeriesLabelIt implements TranslationsStatisticsChartSeriesLabelFr {
	_TranslationsStatisticsChartSeriesLabelIt._(this._root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String movingAverage({required Object metric, required Object count}) => '${metric} (media di ${count} rifornimenti)';
	@override String monthlySum({required Object metric}) => '${metric} (totale/mese)';
	@override String monthlyAverage({required Object metric}) => '${metric} (media/mese)';
}

/// The flat map containing all translations for locale <it>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsIt {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'app_title' => 'Asek',
			'global.loading' => 'Caricamento...',
			'global.forms.required' => 'Questo campo è obbligatorio',
			'global.forms.invalid' => 'Questo campo non è valido',
			'global.forms.save' => 'Salva',
			'global.forms.cancel' => 'Annulla',
			'global.forms.success' => 'Salvataggio riuscito',
			'global.forms.error' => 'Si è verificato un errore',
			'global.forms.notSpecified' => 'Non specificato',
			'global.date.noDate' => 'Data sconosciuta',
			'global.date.formatReadable' => 'd MMMM yyyy',
			'global.date.monthFormat' => 'MMMM',
			'global.date.monthShortFormat' => 'MMM',
			'global.date.monthYearFormat' => 'MMMM yyyy',
			'global.tiles.restoreDefaults' => 'Ripristina i riquadri predefiniti',
			'global.tiles.deleteAll' => 'Elimina tutti i riquadri',
			'global.confirm' => 'Conferma',
			'global.delete' => 'Elimina',
			'global.deleteAll' => 'Elimina tutto',
			'global.yes' => 'Sì',
			'global.no' => 'No',
			'global.csv.saveTitle' => 'Salva il file CSV',
			'global.csv.exportCancelled' => 'Esportazione annullata',
			'global.csv.importCancelled' => 'Nessun file selezionato',
			'global.loadError' => 'Impossibile leggere i tuoi rifornimenti.',
			'global.retry' => 'Riprova',
			'settings.title' => 'Impostazioni',
			'settings.appearance' => 'Aspetto',
			'settings.changeTheme' => 'Cambia tema',
			'settings.themes.system' => 'Sistema',
			'settings.themes.light' => 'Chiaro',
			'settings.themes.dark' => 'Scuro',
			'settings.region' => 'Lingua e regione',
			'settings.language' => 'Lingua',
			'settings.dateFormat' => 'Formato della data',
			'settings.currency' => 'Valuta',
			'settings.automatic' => 'Automatico',
			'settings.automaticValue' => ({required Object value}) => 'Automatico (${value})',
			'settings.languageHint' => 'Automatico: lingua del telefono.',
			'settings.dateFormatHint' => 'Automatico: segue la lingua.',
			'settings.currencyHint' => 'Automatico: segue la regione del telefono. Gli importi già inseriti non vengono convertiti.',
			'settings.data.title' => 'Dati',
			'settings.data.exportProfile' => 'Esporta il profilo completo',
			'settings.data.exportProfileHint' => 'Rifornimenti, riquadri e impostazioni, per ritrovare tutto dopo una reinstallazione.',
			'settings.data.importProfile' => 'Importa un profilo',
			'settings.data.importProfileHint' => 'Sostituisce tutti i dati attuali.',
			'settings.data.exportFillUps' => 'Esporta i rifornimenti',
			'settings.data.exportFillUpsHint' => 'File CSV, leggibile in un foglio di calcolo.',
			'settings.data.importFillUps' => 'Importa rifornimenti',
			'settings.data.importFillUpsHint' => 'Aggiunge i rifornimenti di un file CSV a quelli dell\'app.',
			'settings.data.deleteFillUps' => 'Elimina tutti i rifornimenti',
			'settings.data.deleteFillUpsHint' => 'Mantiene i riquadri e le impostazioni.',
			'settings.data.reset' => 'Reimposta l\'app',
			'settings.data.resetHint' => 'Cancella i rifornimenti, i riquadri e le impostazioni.',
			'settings.data.importConfirm' => ({required Object date, required Object count, required Object current}) => 'Profilo del ${date}, con ${count} rifornimenti. Sostituirà i tuoi dati attuali: ${current} rifornimenti, riquadri e impostazioni.',
			'settings.data.replace' => 'Sostituisci',
			'settings.data.resetConfirm' => 'Cancellare definitivamente tutti i rifornimenti, i riquadri e le impostazioni? Ricordati di esportare prima il profilo.',
			'settings.data.resetAction' => 'Reimposta',
			'settings.data.profileExported' => 'Profilo esportato',
			'settings.data.profileImported' => 'Profilo importato',
			'settings.data.resetDone' => 'App reimpostata',
			'settings.data.invalidProfile' => 'Questo file non è un profilo Asek valido.',
			'settings.data.newerProfile' => 'Questo profilo proviene da una versione più recente: aggiorna l\'app.',
			'settings.data.csvImport.added' => ({required Object added}) => 'Rifornimenti importati: ${added}',
			'settings.data.csvImport.addedAndSkipped' => ({required Object added, required Object skipped}) => 'Rifornimenti importati: ${added}. Già presenti, ignorati: ${skipped}.',
			'settings.data.csvImport.nothingNew' => 'Tutti i rifornimenti di questo file sono già nell\'app.',
			'settings.data.csvImport.noFillUp' => 'Questo file non contiene alcun rifornimento.',
			'settings.data.csvImport.invalidFile' => 'Questo file non è un\'esportazione di rifornimenti di Asek, o le sue colonne sono cambiate. Non è stato importato nulla.',
			'settings.data.csvImport.invalidLine' => ({required Object line, required Object value}) => 'Riga ${line} illeggibile: «${value}». Non è stato importato nulla.',
			'settings.privacy.section' => 'Privacy',
			'settings.privacy.title' => 'Informativa sulla privacy',
			'settings.privacy.hint' => 'Che cosa fa l\'app con i tuoi dati.',
			'settings.privacy.updated' => 'Ultimo aggiornamento: 24 dicembre 2026',
			'settings.privacy.sections.0.title' => 'I tuoi dati restano sul tuo telefono',
			'settings.privacy.sections.0.text' => 'I tuoi rifornimenti (data, prezzo, volume, distanza, chilometraggio, luogo) e le tue impostazioni sono salvati sul tuo telefono. Asek non ha account, pubblicità né strumenti di analisi. L\'app non invia i tuoi dati allo sviluppatore, che non ha alcun server per riceverli.',
			'settings.privacy.sections.1.title' => 'La tua posizione',
			'settings.privacy.sections.1.text' => 'La posizione è facoltativa: puoi scrivere l\'indirizzo o lasciare vuoto il luogo. Se la consenti, viene letta solo mentre il modulo di un rifornimento è aperto, per compilarne il luogo, mai in background. Puoi revocare questa autorizzazione nelle impostazioni di Android.',
			'settings.privacy.sections.2.title' => 'La ricerca degli indirizzi',
			'settings.privacy.sections.2.text' => 'Per trovare un indirizzo a partire da una posizione, o viceversa, l\'app invia quella posizione o quell\'indirizzo al servizio di indirizzi di Android, di solito fornito da Google, che li tratta secondo la propria informativa sulla privacy.',
			'settings.privacy.sections.3.title' => 'La mappa',
			'settings.privacy.sections.3.text' => 'La mappa dei rifornimenti viene scaricata dai server di OpenStreetMap. Come per qualsiasi sito web, questi ricevono il tuo indirizzo IP, il nome dell\'app e le zone della mappa visualizzate, ma non l\'elenco dei tuoi rifornimenti. La loro informativa: https://osmfoundation.org/wiki/Privacy_Policy',
			'settings.privacy.sections.4.title' => 'Esportazioni e backup',
			'settings.privacy.sections.4.text' => 'I file che esporti vengono salvati dove scegli tu. Non sono cifrati e contengono i luoghi dei tuoi rifornimenti: condividili con prudenza. Se il backup di Android è attivo sul tuo telefono, può copiare i dati dell\'app nel tuo account Google.',
			'settings.privacy.sections.5.title' => 'Conservazione ed eliminazione',
			'settings.privacy.sections.5.text' => 'I tuoi dati sono conservati finché non li elimini: un rifornimento dalla cronologia, oppure tutto dalle impostazioni, nella sezione dei dati. Anche disinstallare l\'app li cancella dal telefono. I file esportati e i backup di Android vanno eliminati separatamente.',
			'settings.privacy.sections.6.title' => 'Sicurezza',
			'settings.privacy.sections.6.text' => 'I dati sono salvati nello spazio privato dell\'app, a cui le altre app non hanno accesso. La mappa viene scaricata tramite una connessione cifrata (HTTPS).',
			'settings.privacy.sections.7.title' => 'Google Play',
			'settings.privacy.sections.7.text' => 'Se installi l\'app da Google Play, Google può fornire allo sviluppatore statistiche e segnalazioni di arresti anomali che non ti identificano, in base alle impostazioni del tuo telefono.',
			'settings.privacy.sections.8.title' => 'Contatti e modifiche',
			'settings.privacy.sections.8.text' => 'Lo sviluppatore di Asek è Timothee-VIARD su GitHub. Per qualsiasi domanda sui tuoi dati: https://github.com/Timothee-VIARD/StatisFuel/issues\nQuella pagina è pubblica: non scriverci informazioni personali. Se questa informativa cambia, la nuova versione e la sua data saranno mostrate qui.',
			'unit.distance' => 'km',
			'unit.volume' => 'L',
			'unit.litersPer100km' => 'L/100km',
			'unit.fillUps' => 'rifornimenti',
			'consumption.warningDeleteAll' => 'Vuoi davvero eliminare tutti i rifornimenti?',
			'consumption.noData' => 'I tuoi rifornimenti appariranno qui.',
			'consumption.totalPrice' => 'Prezzo totale',
			'consumption.volume' => 'Volume',
			'consumption.liters' => 'Litri',
			'consumption.distance' => 'Distanza',
			'consumption.mileage' => 'Chilometraggio',
			'consumption.pricePerLiter' => 'Prezzo/Litro',
			'consumption.modify' => 'Modifica',
			'consumption.place.label' => 'Luogo',
			'consumption.place.utiliserMaPositionActuelle' => 'Usa la mia posizione attuale',
			'consumption.place.hint' => 'Indirizzo o città',
			'consumption.place.unavailable' => 'Posizione non disponibile, puoi inserire l\'indirizzo.',
			'consumption.place.notFound' => 'Indirizzo non trovato: verrà salvato così com\'è.',
			'consumption.place.permission.title' => 'Usare la tua posizione?',
			'consumption.place.permission.text' => 'La tua posizione serve a compilare il luogo del rifornimento e a mostrarlo sulla mappa. Viene letta solo quando aggiungi o modifichi un rifornimento, e salvata sul tuo telefono. Il servizio di indirizzi di Android la riceve per trovare l\'indirizzo.\n\nUna volta consentito l\'accesso, il luogo si compilerà da solo a ogni nuovo rifornimento.',
			'consumption.place.permission.accept' => 'Continua',
			'consumption.place.permission.refuse' => 'Non ora',
			'consumption.date' => 'Data',
			'consumption.newConsumption' => 'Nuovo rifornimento',
			'consumption.form.newTitle' => 'Nuovo rifornimento',
			'consumption.form.editTitle' => 'Modifica rifornimento',
			'consumption.form.close' => 'Chiudi',
			'consumption.form.fuel' => 'Carburante',
			'consumption.form.trip' => 'Tragitto',
			'consumption.form.computed' => 'Calcolato',
			'consumption.form.partialHint' => 'Il serbatoio non è stato riempito del tutto',
			'consumption.form.partialPending' => 'Il consumo sarà calcolato al prossimo pieno.',
			'consumption.form.partialIncluded' => 'Include i rifornimenti parziali precedenti',
			'consumption.form.previousMileage' => ({required Object value}) => 'Lettura precedente: ${value}',
			'consumption.form.deleteConfirm' => ({required Object date}) => 'Eliminare il rifornimento del ${date}?',
			'consumption.form.discardConfirm' => 'Chiudere senza salvare le modifiche?',
			'consumption.form.discard' => 'Non salvare',
			'consumption.form.saveError' => 'Impossibile salvare il rifornimento. I dati inseriti sono ancora qui: riprova.',
			'consumption.incomplete' => 'Rifornimento incompleto',
			'consumption.partial' => 'Rifornimento parziale',
			'dashboard.title' => 'Dashboard',
			'dashboard.averageConsumption' => 'Consumo medio',
			'dashboard.averageCostPerKm' => 'Costo medio per km',
			'dashboard.addConsumption' => 'Aggiungi un rifornimento',
			'dashboard.lastConsumptionInfo' => 'Dati dell\'ultimo rifornimento',
			'dashboard.averageDistanceBetweenFillUps' => 'Distanza media tra i rifornimenti',
			'dashboard.estimatedDistanceBeforeNextFillUp' => 'Distanza stimata fino al prossimo rifornimento',
			'dashboard.distanceDriven' => 'Distanza percorsa',
			'dashboard.expense' => 'Spesa',
			'dashboard.fillUps' => 'Numero di rifornimenti',
			'dashboard.date' => 'Data',
			'dashboard.literPrice' => 'Prezzo al litro',
			'dashboard.volume' => 'Volume',
			'dashboard.cost' => 'Costo',
			'dashboard.distance' => 'Distanza',
			'dashboard.consumption' => 'Consumo',
			'dashboard.quickAction' => 'Azione rapida',
			'dashboard.info' => 'Informazioni',
			'dashboard.comparedToAverage' => ({required Object period}) => 'rispetto alla media ${period}',
			'dashboard.edit.title' => 'Modifica la dashboard',
			'dashboard.edit.period' => 'Periodo delle metriche',
			'dashboard.edit.done' => 'Fine',
			'dashboard.edit.deleteAllConfirm' => 'Eliminare tutti i riquadri della dashboard? Potrai aggiungerli di nuovo o ripristinare quelli predefiniti.',
			'dashboard.edit.cards' => 'Schede visualizzate',
			'dashboard.edit.cardsHint' => 'Trascina una scheda per spostarla.',
			'dashboard.edit.available' => 'Schede da aggiungere',
			'dashboard.edit.allAdded' => 'Tutte le schede sono visualizzate.',
			'dashboard.edit.empty' => 'Nessuna scheda visualizzata',
			'dashboard.edit.add' => 'Aggiungi la scheda',
			'dashboard.edit.remove' => 'Rimuovi la scheda',
			'dashboard.edit.expand' => 'Espandi a due colonne',
			'dashboard.edit.shrink' => 'Riduci a una colonna',
			'dashboard.welcome.title' => 'Ti diamo il benvenuto!',
			'dashboard.welcome.text' => 'Annota ogni rifornimento, l\'app calcola il resto.',
			'dashboard.welcome.consumption' => 'I tuoi consumi, rifornimento dopo rifornimento',
			'dashboard.welcome.costs' => 'Quanto ti costa davvero ogni chilometro',
			'dashboard.welcome.privacy' => 'I tuoi rifornimenti restano sul tuo telefono, senza account',
			'dashboard.welcome.addFirst' => 'Aggiungi il mio primo rifornimento',
			'dashboard.welcome.importProfile' => 'Ho già un profilo esportato',
			'history.title' => 'Cronologia',
			'history.messages.updated' => 'Rifornimento aggiornato',
			'history.messages.deleted' => 'Rifornimento eliminato',
			'history.messages.deletedAll' => 'Tutti i rifornimenti eliminati',
			'history.messages.exported' => 'Esportazione CSV completata',
			'history.messages.deleteError' => 'Impossibile eliminare il rifornimento.',
			'history.filters.title' => 'Filtra',
			'history.filters.allDates' => 'Tutte le date',
			'history.filters.station' => 'Stazione',
			'history.filters.showAllStations' => ({required Object count}) => 'Mostra le ${count} stazioni',
			'history.filters.reset' => 'Reimposta',
			'history.filters.apply' => ({required Object count}) => 'Mostra risultati (${count})',
			'history.filters.results' => ({required Object count, required Object total}) => 'Risultati: ${count} su ${total}',
			'history.filters.noResults' => 'Nessun rifornimento corrisponde ai filtri',
			'history.calendar.show' => 'Vista calendario',
			'history.calendar.showList' => 'Vista elenco',
			'history.calendar.empty' => 'Nessun rifornimento in questo mese',
			'period.threeMonths' => '3 mesi',
			'period.sixMonths' => '6 mesi',
			'period.oneYear' => '1 anno',
			'period.all' => 'Tutto',
			'period.range.threeMonths' => 'su 3 mesi',
			'period.range.sixMonths' => 'su 6 mesi',
			'period.range.oneYear' => 'su 1 anno',
			'period.range.all' => 'dall\'inizio',
			'statistics.title' => 'Statistiche',
			'statistics.average' => 'Media',
			'statistics.noDataForPeriod' => 'Nessun dato per questo periodo',
			'statistics.consumptionChart.title' => 'Consumo (L/100km)',
			'statistics.consumptionChart.fillUp' => 'Rifornimento',
			'statistics.consumptionChart.movingAverage' => ({required Object count}) => 'Media su ${count} rifornimenti',
			'statistics.expensesChart.title' => 'Spese mensili',
			'statistics.pricePerLiterChart.title' => 'Prezzo al litro',
			'statistics.costPerKmChart.title' => 'Costo per km',
			'statistics.edit.title' => 'Modifica le statistiche',
			'statistics.edit.hint' => 'Trascina un riquadro per spostarlo.',
			'statistics.edit.deleteAllConfirm' => 'Eliminare tutti i riquadri della pagina, compresi i tuoi grafici? Potrai ripristinare i riquadri predefiniti.',
			'statistics.edit.done' => 'Fine',
			'statistics.monthlyComparison.title' => 'Confronto mensile',
			'statistics.monthlyComparison.subtitle' => 'Spesa dell\'ultimo mese completo, rispetto all\'anno precedente',
			'statistics.monthlyComparison.notEnoughData' => 'Ancora nessun confronto: nessuna spesa in uno dei due mesi',
			'statistics.bestWorstFillUp.title' => 'Miglior e peggior rifornimento',
			'statistics.bestWorstFillUp.best' => 'Migliore',
			'statistics.bestWorstFillUp.worst' => 'Peggiore',
			'statistics.bestWorstFillUp.notEnoughData' => 'Servono almeno due rifornimenti in questo periodo',
			'statistics.chart.add' => 'Aggiungi un grafico',
			'statistics.chart.newTitle' => 'Nuovo grafico',
			'statistics.chart.editTitle' => 'Modifica grafico',
			'statistics.chart.preview' => 'Anteprima',
			'statistics.chart.title' => 'Titolo',
			'statistics.chart.titleHint' => 'Es.: Prezzo al litro',
			'statistics.chart.type' => 'Tipo',
			'statistics.chart.kind.line' => 'Linea',
			'statistics.chart.kind.bar' => 'Barre',
			'statistics.chart.data' => 'Dati',
			'statistics.chart.addSeries' => 'Aggiungi un dato',
			'statistics.chart.removeSeries' => 'Rimuovi questo dato',
			'statistics.chart.metric' => 'Dato',
			'statistics.chart.aggregation' => 'Raggruppamento',
			'statistics.chart.movingAverage' => 'Media mobile',
			'statistics.chart.movingAverageNone' => 'Nessuna',
			'statistics.chart.movingAverageCount' => ({required Object count}) => 'Su ${count} rifornimenti',
			'statistics.chart.style' => 'Stile',
			'statistics.chart.styles.main' => 'Principale',
			'statistics.chart.styles.light' => 'Discreto',
			'statistics.chart.color' => 'Colore',
			'statistics.chart.options' => 'Opzioni',
			'statistics.chart.averageLine' => 'Linea della media',
			'statistics.chart.yFromZero' => 'Asse verticale a partire da 0',
			'statistics.chart.trend' => 'Linea di tendenza',
			'statistics.chart.separateScale' => 'Scala separata (asse destro)',
			'statistics.chart.separateScaleForced' => 'Unità diversa dal primo dato',
			'statistics.chart.leftAxisName' => 'Nome dell\'asse sinistro',
			'statistics.chart.rightAxisName' => 'Nome dell\'asse destro',
			'statistics.chart.axisNameHelper' => 'Facoltativo: nome automatico se vuoto',
			'statistics.chart.trendLegend' => ({required Object value}) => 'Tendenza: ${value} / mese',
			'statistics.chart.save' => 'Salva',
			'statistics.chart.edit' => 'Modifica',
			'statistics.chart.deleteConfirm' => ({required Object title}) => 'Eliminare il grafico «${title}»?',
			'statistics.chart.noCharts' => 'Nessun riquadro',
			'statistics.chart.metrics.litersPer100km' => 'Consumo',
			'statistics.chart.metrics.costPerKm' => 'Costo per km',
			'statistics.chart.metrics.pricePerLiter' => 'Prezzo al litro',
			'statistics.chart.metrics.totalPrice' => 'Spesa',
			'statistics.chart.metrics.liters' => 'Volume',
			'statistics.chart.metrics.distance' => 'Distanza',
			'statistics.chart.metrics.fillUps' => 'Numero di rifornimenti',
			'statistics.chart.aggregations.perFillUp' => 'Per rifornimento',
			'statistics.chart.aggregations.monthlySum' => 'Totale mensile',
			'statistics.chart.aggregations.monthlyAverage' => 'Media mensile',
			'statistics.chart.seriesLabel.movingAverage' => ({required Object metric, required Object count}) => '${metric} (media di ${count} rifornimenti)',
			'statistics.chart.seriesLabel.monthlySum' => ({required Object metric}) => '${metric} (totale/mese)',
			'statistics.chart.seriesLabel.monthlyAverage' => ({required Object metric}) => '${metric} (media/mese)',
			'statistics.stationsRanking.title' => 'Distributori più economici',
			'statistics.stationsRanking.notEnoughData' => 'Servono almeno due distributori localizzati con un prezzo in questo periodo',
			'statistics.stationsRanking.showAll' => ({required Object count}) => 'Mostra tutto (${count})',
			'statistics.stationsRanking.showLess' => 'Mostra meno',
			'statistics.stationsRanking.fillUps' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(n, one: '${n} rifornimento', other: '${n} rifornimenti', ), 
			'statistics.stationsMap.title' => 'Mappa dei rifornimenti',
			'statistics.stationsMap.empty' => 'Nessun rifornimento con posizione in questo periodo',
			'statistics.stationsMap.offline' => 'Impossibile caricare la mappa offline',
			'statistics.stationsMap.partiallyOffline' => 'Offline: mappa incompleta',
			'statistics.stationsMap.unavailable' => 'La mappa non è al momento disponibile',
			'statistics.stationsMap.retry' => 'Riprova',
			'statistics.stationsMap.open' => 'Apri la mappa a schermo intero',
			'statistics.stationsMap.averagePrice' => 'Prezzo medio',
			'statistics.stationsMap.lastFillUp' => 'Ultimo rifornimento',
			'statistics.noFillUp' => 'Le tue statistiche appariranno qui dopo il primo rifornimento.',
			_ => null,
		};
	}
}
