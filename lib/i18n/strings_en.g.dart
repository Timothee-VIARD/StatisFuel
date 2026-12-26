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
class TranslationsEn with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsEn({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	late final TranslationsEn _root = this; // ignore: unused_field

	@override 
	TranslationsEn $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsEn(meta: meta ?? this.$meta);

	// Translations
	@override String get app_title => 'Asek';
	@override late final _TranslationsGlobalEn global = _TranslationsGlobalEn._(_root);
	@override late final _TranslationsSettingsEn settings = _TranslationsSettingsEn._(_root);
	@override late final _TranslationsUnitEn unit = _TranslationsUnitEn._(_root);
	@override late final _TranslationsConsumptionEn consumption = _TranslationsConsumptionEn._(_root);
	@override late final _TranslationsDashboardEn dashboard = _TranslationsDashboardEn._(_root);
	@override late final _TranslationsHistoryEn history = _TranslationsHistoryEn._(_root);
	@override late final _TranslationsPeriodEn period = _TranslationsPeriodEn._(_root);
	@override late final _TranslationsStatisticsEn statistics = _TranslationsStatisticsEn._(_root);
}

// Path: global
class _TranslationsGlobalEn implements TranslationsGlobalFr {
	_TranslationsGlobalEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get loading => 'Loading...';
	@override late final _TranslationsGlobalFormsEn forms = _TranslationsGlobalFormsEn._(_root);
	@override late final _TranslationsGlobalDateEn date = _TranslationsGlobalDateEn._(_root);
	@override late final _TranslationsGlobalTilesEn tiles = _TranslationsGlobalTilesEn._(_root);
	@override String get confirm => 'Confirm';
	@override String get delete => 'Delete';
	@override String get deleteAll => 'Delete all';
	@override String get yes => 'Yes';
	@override String get no => 'No';
	@override late final _TranslationsGlobalCsvEn csv = _TranslationsGlobalCsvEn._(_root);
	@override String get loadError => 'Your fill-ups could not be read.';
	@override String get retry => 'Try again';
}

// Path: settings
class _TranslationsSettingsEn implements TranslationsSettingsFr {
	_TranslationsSettingsEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Settings';
	@override String get appearance => 'Appearance';
	@override String get changeTheme => 'Change theme';
	@override late final _TranslationsSettingsThemesEn themes = _TranslationsSettingsThemesEn._(_root);
	@override String get region => 'Language and region';
	@override String get language => 'Language';
	@override String get dateFormat => 'Date format';
	@override String get currency => 'Currency';
	@override String get automatic => 'Automatic';
	@override String automaticValue({required Object value}) => 'Automatic (${value})';
	@override String get languageHint => 'Automatic: language of the phone.';
	@override String get dateFormatHint => 'Automatic: follows the language.';
	@override String get currencyHint => 'Automatic: follows the region of the phone. Amounts already entered are not converted.';
	@override late final _TranslationsSettingsDataEn data = _TranslationsSettingsDataEn._(_root);
	@override late final _TranslationsSettingsPrivacyEn privacy = _TranslationsSettingsPrivacyEn._(_root);
}

// Path: unit
class _TranslationsUnitEn implements TranslationsUnitFr {
	_TranslationsUnitEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get distance => 'km';
	@override String get volume => 'L';
	@override String get litersPer100km => 'L/100km';
	@override String get fillUps => 'fill-ups';
}

// Path: consumption
class _TranslationsConsumptionEn implements TranslationsConsumptionFr {
	_TranslationsConsumptionEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get warningDeleteAll => 'Are you sure you want to delete all fill-ups?';
	@override String get noData => 'Your fill-ups will appear here.';
	@override String get totalPrice => 'Total price';
	@override String get volume => 'Volume';
	@override String get liters => 'Liters';
	@override String get distance => 'Distance';
	@override String get mileage => 'Mileage';
	@override String get pricePerLiter => 'Price/Liter';
	@override String get modify => 'Edit';
	@override late final _TranslationsConsumptionPlaceEn place = _TranslationsConsumptionPlaceEn._(_root);
	@override String get date => 'Date';
	@override String get newConsumption => 'New fill-up';
	@override late final _TranslationsConsumptionFormEn form = _TranslationsConsumptionFormEn._(_root);
	@override String get incomplete => 'Incomplete fill-up';
	@override String get partial => 'Partial fill-up';
}

// Path: dashboard
class _TranslationsDashboardEn implements TranslationsDashboardFr {
	_TranslationsDashboardEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Dashboard';
	@override String get averageConsumption => 'Average consumption';
	@override String get averageCostPerKm => 'Average cost per km';
	@override String get addConsumption => 'Add a fill-up';
	@override String get lastConsumptionInfo => 'Last fill-up details';
	@override String get averageDistanceBetweenFillUps => 'Average distance between fill-ups';
	@override String get estimatedDistanceBeforeNextFillUp => 'Estimated distance before next fill-up';
	@override String get distanceDriven => 'Distance driven';
	@override String get expense => 'Spending';
	@override String get fillUps => 'Number of fill-ups';
	@override String get date => 'Date';
	@override String get literPrice => 'Price per liter';
	@override String get volume => 'Volume';
	@override String get cost => 'Cost';
	@override String get distance => 'Distance';
	@override String get consumption => 'Consumption';
	@override String get quickAction => 'Quick action';
	@override String get info => 'Information';
	@override String comparedToAverage({required Object period}) => 'compared to the average ${period}';
	@override late final _TranslationsDashboardEditEn edit = _TranslationsDashboardEditEn._(_root);
	@override late final _TranslationsDashboardWelcomeEn welcome = _TranslationsDashboardWelcomeEn._(_root);
}

// Path: history
class _TranslationsHistoryEn implements TranslationsHistoryFr {
	_TranslationsHistoryEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'History';
	@override late final _TranslationsHistoryMessagesEn messages = _TranslationsHistoryMessagesEn._(_root);
	@override late final _TranslationsHistoryFiltersEn filters = _TranslationsHistoryFiltersEn._(_root);
	@override late final _TranslationsHistoryCalendarEn calendar = _TranslationsHistoryCalendarEn._(_root);
}

// Path: period
class _TranslationsPeriodEn implements TranslationsPeriodFr {
	_TranslationsPeriodEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get threeMonths => '3 months';
	@override String get sixMonths => '6 months';
	@override String get oneYear => '1 year';
	@override String get all => 'All';
	@override late final _TranslationsPeriodRangeEn range = _TranslationsPeriodRangeEn._(_root);
}

// Path: statistics
class _TranslationsStatisticsEn implements TranslationsStatisticsFr {
	_TranslationsStatisticsEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Statistics';
	@override String get average => 'Average';
	@override String get noDataForPeriod => 'No data for this period';
	@override late final _TranslationsStatisticsConsumptionChartEn consumptionChart = _TranslationsStatisticsConsumptionChartEn._(_root);
	@override late final _TranslationsStatisticsExpensesChartEn expensesChart = _TranslationsStatisticsExpensesChartEn._(_root);
	@override late final _TranslationsStatisticsPricePerLiterChartEn pricePerLiterChart = _TranslationsStatisticsPricePerLiterChartEn._(_root);
	@override late final _TranslationsStatisticsCostPerKmChartEn costPerKmChart = _TranslationsStatisticsCostPerKmChartEn._(_root);
	@override late final _TranslationsStatisticsEditEn edit = _TranslationsStatisticsEditEn._(_root);
	@override late final _TranslationsStatisticsMonthlyComparisonEn monthlyComparison = _TranslationsStatisticsMonthlyComparisonEn._(_root);
	@override late final _TranslationsStatisticsBestWorstFillUpEn bestWorstFillUp = _TranslationsStatisticsBestWorstFillUpEn._(_root);
	@override late final _TranslationsStatisticsChartEn chart = _TranslationsStatisticsChartEn._(_root);
	@override late final _TranslationsStatisticsStationsRankingEn stationsRanking = _TranslationsStatisticsStationsRankingEn._(_root);
	@override late final _TranslationsStatisticsStationsMapEn stationsMap = _TranslationsStatisticsStationsMapEn._(_root);
	@override String get noFillUp => 'Your statistics will appear here after your first fill-up.';
}

// Path: global.forms
class _TranslationsGlobalFormsEn implements TranslationsGlobalFormsFr {
	_TranslationsGlobalFormsEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get required => 'This field is required';
	@override String get invalid => 'This field is invalid';
	@override String get save => 'Save';
	@override String get cancel => 'Cancel';
	@override String get success => 'Saved successfully';
	@override String get error => 'An error occurred';
	@override String get notSpecified => 'Not specified';
}

// Path: global.date
class _TranslationsGlobalDateEn implements TranslationsGlobalDateFr {
	_TranslationsGlobalDateEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get noDate => 'Unknown date';
	@override String get formatReadable => 'd MMMM yyyy';
	@override String get monthFormat => 'MMMM';
	@override String get monthShortFormat => 'MMM';
	@override String get monthYearFormat => 'MMMM yyyy';
}

// Path: global.tiles
class _TranslationsGlobalTilesEn implements TranslationsGlobalTilesFr {
	_TranslationsGlobalTilesEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get restoreDefaults => 'Restore default tiles';
	@override String get deleteAll => 'Delete all tiles';
}

// Path: global.csv
class _TranslationsGlobalCsvEn implements TranslationsGlobalCsvFr {
	_TranslationsGlobalCsvEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get saveTitle => 'Save the CSV file';
	@override String get exportCancelled => 'Export cancelled';
	@override String get importCancelled => 'No file selected';
}

// Path: settings.themes
class _TranslationsSettingsThemesEn implements TranslationsSettingsThemesFr {
	_TranslationsSettingsThemesEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get system => 'System';
	@override String get light => 'Light';
	@override String get dark => 'Dark';
}

// Path: settings.data
class _TranslationsSettingsDataEn implements TranslationsSettingsDataFr {
	_TranslationsSettingsDataEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Data';
	@override String get exportProfile => 'Export full profile';
	@override String get exportProfileHint => 'Fill-ups, tiles and settings, to get everything back after reinstalling.';
	@override String get importProfile => 'Import a profile';
	@override String get importProfileHint => 'Replaces all current data.';
	@override String get exportFillUps => 'Export fill-ups';
	@override String get exportFillUpsHint => 'CSV file, readable in a spreadsheet.';
	@override String get importFillUps => 'Import fill-ups';
	@override String get importFillUpsHint => 'Adds the fill-ups of a CSV file to those of the app.';
	@override String get deleteFillUps => 'Delete all fill-ups';
	@override String get deleteFillUpsHint => 'Keeps the tiles and the settings.';
	@override String get reset => 'Reset the app';
	@override String get resetHint => 'Erases the fill-ups, tiles and settings.';
	@override String importConfirm({required Object date, required Object count, required Object current}) => 'Profile of ${date}, with ${count} fill-ups. It will replace your current data: ${current} fill-ups, tiles and settings.';
	@override String get replace => 'Replace';
	@override String get resetConfirm => 'Permanently erase all your fill-ups, tiles and settings? Consider exporting your profile first.';
	@override String get resetAction => 'Reset';
	@override String get profileExported => 'Profile exported';
	@override String get profileImported => 'Profile imported';
	@override String get resetDone => 'App reset';
	@override String get invalidProfile => 'This file is not a valid Asek profile.';
	@override String get newerProfile => 'This profile comes from a newer version: update the app.';
	@override late final _TranslationsSettingsDataCsvImportEn csvImport = _TranslationsSettingsDataCsvImportEn._(_root);
}

// Path: settings.privacy
class _TranslationsSettingsPrivacyEn implements TranslationsSettingsPrivacyFr {
	_TranslationsSettingsPrivacyEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get section => 'Privacy';
	@override String get title => 'Privacy policy';
	@override String get hint => 'What the app does with your data.';
	@override String get updated => 'Last updated: 24 December 2026';
	@override List<dynamic> get sections => [
		_TranslationsSettingsPrivacy$sections$0i0$En._(_root),
		_TranslationsSettingsPrivacy$sections$0i1$En._(_root),
		_TranslationsSettingsPrivacy$sections$0i2$En._(_root),
		_TranslationsSettingsPrivacy$sections$0i3$En._(_root),
		_TranslationsSettingsPrivacy$sections$0i4$En._(_root),
		_TranslationsSettingsPrivacy$sections$0i5$En._(_root),
		_TranslationsSettingsPrivacy$sections$0i6$En._(_root),
		_TranslationsSettingsPrivacy$sections$0i7$En._(_root),
		_TranslationsSettingsPrivacy$sections$0i8$En._(_root),
	];
}

// Path: consumption.place
class _TranslationsConsumptionPlaceEn implements TranslationsConsumptionPlaceFr {
	_TranslationsConsumptionPlaceEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get label => 'Place';
	@override String get utiliserMaPositionActuelle => 'Use my current location';
	@override String get hint => 'Address or city';
	@override String get unavailable => 'Location unavailable, you can type the address.';
	@override String get notFound => 'Address not found: it will be saved as is.';
	@override late final _TranslationsConsumptionPlacePermissionEn permission = _TranslationsConsumptionPlacePermissionEn._(_root);
}

// Path: consumption.form
class _TranslationsConsumptionFormEn implements TranslationsConsumptionFormFr {
	_TranslationsConsumptionFormEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get newTitle => 'New fill-up';
	@override String get editTitle => 'Edit fill-up';
	@override String get close => 'Close';
	@override String get fuel => 'Fuel';
	@override String get trip => 'Trip';
	@override String get computed => 'Calculated';
	@override String get partialHint => 'The tank was not filled to the top';
	@override String get partialPending => 'The consumption will be calculated at the next full tank.';
	@override String get partialIncluded => 'Includes the previous partial fill-ups';
	@override String previousMileage({required Object value}) => 'Previous reading: ${value}';
	@override String deleteConfirm({required Object date}) => 'Delete the fill-up of ${date}?';
	@override String get discardConfirm => 'Close without saving your changes?';
	@override String get discard => 'Don\'t save';
	@override String get saveError => 'The fill-up could not be saved. What you typed is still here: try again.';
}

// Path: dashboard.edit
class _TranslationsDashboardEditEn implements TranslationsDashboardEditFr {
	_TranslationsDashboardEditEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Edit dashboard';
	@override String get period => 'Period of the metrics';
	@override String get done => 'Done';
	@override String get deleteAllConfirm => 'Delete all the tiles of the dashboard? You can add them again or restore the default tiles.';
	@override String get cards => 'Displayed cards';
	@override String get cardsHint => 'Drag a card to move it.';
	@override String get available => 'Cards to add';
	@override String get allAdded => 'All the cards are displayed.';
	@override String get empty => 'No card displayed';
	@override String get add => 'Add the card';
	@override String get remove => 'Remove the card';
	@override String get expand => 'Expand to two columns';
	@override String get shrink => 'Shrink to one column';
}

// Path: dashboard.welcome
class _TranslationsDashboardWelcomeEn implements TranslationsDashboardWelcomeFr {
	_TranslationsDashboardWelcomeEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Welcome!';
	@override String get text => 'Log each fill-up, the app works out the rest.';
	@override String get consumption => 'Your fuel consumption, fill-up after fill-up';
	@override String get costs => 'What each kilometre really costs you';
	@override String get privacy => 'Your fill-ups stay on your phone, no account needed';
	@override String get addFirst => 'Add my first fill-up';
	@override String get importProfile => 'I already have an exported profile';
}

// Path: history.messages
class _TranslationsHistoryMessagesEn implements TranslationsHistoryMessagesFr {
	_TranslationsHistoryMessagesEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get updated => 'Fill-up updated';
	@override String get deleted => 'Fill-up deleted';
	@override String get deletedAll => 'All fill-ups deleted';
	@override String get exported => 'CSV export complete';
	@override String get deleteError => 'The fill-up could not be deleted.';
}

// Path: history.filters
class _TranslationsHistoryFiltersEn implements TranslationsHistoryFiltersFr {
	_TranslationsHistoryFiltersEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Filter';
	@override String get allDates => 'All dates';
	@override String get station => 'Station';
	@override String showAllStations({required Object count}) => 'Show all ${count} stations';
	@override String get reset => 'Reset';
	@override String apply({required Object count}) => 'Show results (${count})';
	@override String results({required Object count, required Object total}) => 'Results: ${count} of ${total}';
	@override String get noResults => 'No fill-up matches the filters';
}

// Path: history.calendar
class _TranslationsHistoryCalendarEn implements TranslationsHistoryCalendarFr {
	_TranslationsHistoryCalendarEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get show => 'Calendar view';
	@override String get showList => 'List view';
	@override String get empty => 'No fill-ups this month';
}

// Path: period.range
class _TranslationsPeriodRangeEn implements TranslationsPeriodRangeFr {
	_TranslationsPeriodRangeEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get threeMonths => 'over 3 months';
	@override String get sixMonths => 'over 6 months';
	@override String get oneYear => 'over 1 year';
	@override String get all => 'since the beginning';
}

// Path: statistics.consumptionChart
class _TranslationsStatisticsConsumptionChartEn implements TranslationsStatisticsConsumptionChartFr {
	_TranslationsStatisticsConsumptionChartEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Consumption (L/100km)';
	@override String get fillUp => 'Fill-up';
	@override String movingAverage({required Object count}) => 'Average over ${count} fill-ups';
}

// Path: statistics.expensesChart
class _TranslationsStatisticsExpensesChartEn implements TranslationsStatisticsExpensesChartFr {
	_TranslationsStatisticsExpensesChartEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Monthly spending';
}

// Path: statistics.pricePerLiterChart
class _TranslationsStatisticsPricePerLiterChartEn implements TranslationsStatisticsPricePerLiterChartFr {
	_TranslationsStatisticsPricePerLiterChartEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Price per liter';
}

// Path: statistics.costPerKmChart
class _TranslationsStatisticsCostPerKmChartEn implements TranslationsStatisticsCostPerKmChartFr {
	_TranslationsStatisticsCostPerKmChartEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Cost per km';
}

// Path: statistics.edit
class _TranslationsStatisticsEditEn implements TranslationsStatisticsEditFr {
	_TranslationsStatisticsEditEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Edit statistics';
	@override String get hint => 'Drag a tile to move it.';
	@override String get deleteAllConfirm => 'Delete all the tiles of the page, including your charts? You can restore the default tiles.';
	@override String get done => 'Done';
}

// Path: statistics.monthlyComparison
class _TranslationsStatisticsMonthlyComparisonEn implements TranslationsStatisticsMonthlyComparisonFr {
	_TranslationsStatisticsMonthlyComparisonEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Monthly comparison';
	@override String get subtitle => 'Spending of the last full month, compared to the previous year';
	@override String get notEnoughData => 'No comparison yet: no spending in one of the two months';
}

// Path: statistics.bestWorstFillUp
class _TranslationsStatisticsBestWorstFillUpEn implements TranslationsStatisticsBestWorstFillUpFr {
	_TranslationsStatisticsBestWorstFillUpEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Best and worst fill-up';
	@override String get best => 'Best';
	@override String get worst => 'Worst';
	@override String get notEnoughData => 'At least two fill-ups are needed for this period';
}

// Path: statistics.chart
class _TranslationsStatisticsChartEn implements TranslationsStatisticsChartFr {
	_TranslationsStatisticsChartEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get add => 'Add a chart';
	@override String get newTitle => 'New chart';
	@override String get editTitle => 'Edit chart';
	@override String get preview => 'Preview';
	@override String get title => 'Title';
	@override String get titleHint => 'E.g. Price per liter';
	@override String get type => 'Type';
	@override late final _TranslationsStatisticsChartKindEn kind = _TranslationsStatisticsChartKindEn._(_root);
	@override String get data => 'Data';
	@override String get addSeries => 'Add data';
	@override String get removeSeries => 'Remove this data';
	@override String get metric => 'Data';
	@override String get aggregation => 'Grouping';
	@override String get movingAverage => 'Moving average';
	@override String get movingAverageNone => 'None';
	@override String movingAverageCount({required Object count}) => 'Over ${count} fill-ups';
	@override String get style => 'Style';
	@override late final _TranslationsStatisticsChartStylesEn styles = _TranslationsStatisticsChartStylesEn._(_root);
	@override String get color => 'Color';
	@override String get options => 'Options';
	@override String get averageLine => 'Average line';
	@override String get yFromZero => 'Vertical axis starts at 0';
	@override String get trend => 'Trend line';
	@override String get separateScale => 'Separate scale (right axis)';
	@override String get separateScaleForced => 'Different unit from the first data';
	@override String get leftAxisName => 'Left axis name';
	@override String get rightAxisName => 'Right axis name';
	@override String get axisNameHelper => 'Optional: automatic name when empty';
	@override String trendLegend({required Object value}) => 'Trend: ${value} / month';
	@override String get save => 'Save';
	@override String get edit => 'Edit';
	@override String deleteConfirm({required Object title}) => 'Delete the chart “${title}”?';
	@override String get noCharts => 'No tiles';
	@override late final _TranslationsStatisticsChartMetricsEn metrics = _TranslationsStatisticsChartMetricsEn._(_root);
	@override late final _TranslationsStatisticsChartAggregationsEn aggregations = _TranslationsStatisticsChartAggregationsEn._(_root);
	@override late final _TranslationsStatisticsChartSeriesLabelEn seriesLabel = _TranslationsStatisticsChartSeriesLabelEn._(_root);
}

// Path: statistics.stationsRanking
class _TranslationsStatisticsStationsRankingEn implements TranslationsStatisticsStationsRankingFr {
	_TranslationsStatisticsStationsRankingEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Cheapest stations';
	@override String get notEnoughData => 'At least two located stations with a price are needed for this period';
	@override String showAll({required Object count}) => 'Show all (${count})';
	@override String get showLess => 'Show less';
	@override String fillUps({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} fill-up',
		other: '${n} fill-ups',
	);
}

// Path: statistics.stationsMap
class _TranslationsStatisticsStationsMapEn implements TranslationsStatisticsStationsMapFr {
	_TranslationsStatisticsStationsMapEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Map of fill-up locations';
	@override String get empty => 'No fill-up with a location in this period';
	@override String get offline => 'The map cannot be loaded offline';
	@override String get partiallyOffline => 'Offline: incomplete map';
	@override String get unavailable => 'The map is currently unavailable';
	@override String get retry => 'Try again';
	@override String get open => 'Open the map in full screen';
	@override String get averagePrice => 'Average price';
	@override String get lastFillUp => 'Last fill-up';
}

// Path: settings.data.csvImport
class _TranslationsSettingsDataCsvImportEn implements TranslationsSettingsDataCsvImportFr {
	_TranslationsSettingsDataCsvImportEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String added({required Object added}) => 'Fill-ups imported: ${added}';
	@override String addedAndSkipped({required Object added, required Object skipped}) => 'Fill-ups imported: ${added}. Already there, skipped: ${skipped}.';
	@override String get nothingNew => 'Every fill-up of this file is already in the app.';
	@override String get noFillUp => 'This file does not contain any fill-up.';
	@override String get invalidFile => 'This file is not an Asek fill-up export, or its columns have changed. Nothing was imported.';
	@override String invalidLine({required Object line, required Object value}) => 'Line ${line} cannot be read: "${value}". Nothing was imported.';
}

// Path: settings.privacy.sections.0
class _TranslationsSettingsPrivacy$sections$0i0$En implements TranslationsSettingsPrivacy$sections$0i0$Fr {
	_TranslationsSettingsPrivacy$sections$0i0$En._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Your data stays on your phone';
	@override String get text => 'Your fill-ups (date, price, volume, distance, mileage, place) and your settings are saved on your phone. Asek has no account, no advertising and no analytics. The app does not send your data to the developer, who has no server to receive it.';
}

// Path: settings.privacy.sections.1
class _TranslationsSettingsPrivacy$sections$0i1$En implements TranslationsSettingsPrivacy$sections$0i1$Fr {
	_TranslationsSettingsPrivacy$sections$0i1$En._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Your location';
	@override String get text => 'Location is optional: you can type the address yourself or leave the place empty. If you allow it, it is only read while the form of a fill-up is open, to fill in its place, never in the background. You can withdraw this permission in the Android settings.';
}

// Path: settings.privacy.sections.2
class _TranslationsSettingsPrivacy$sections$0i2$En implements TranslationsSettingsPrivacy$sections$0i2$Fr {
	_TranslationsSettingsPrivacy$sections$0i2$En._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Address search';
	@override String get text => 'To find an address from a location, or the other way round, the app sends that location or address to the Android address service, usually provided by Google, which handles it under its own privacy policy.';
}

// Path: settings.privacy.sections.3
class _TranslationsSettingsPrivacy$sections$0i3$En implements TranslationsSettingsPrivacy$sections$0i3$Fr {
	_TranslationsSettingsPrivacy$sections$0i3$En._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'The map';
	@override String get text => 'The map of fill-up locations is downloaded from the OpenStreetMap servers. As with any website, they receive your IP address, the name of the app and the map areas displayed, but not the list of your fill-ups. Their policy: https://osmfoundation.org/wiki/Privacy_Policy';
}

// Path: settings.privacy.sections.4
class _TranslationsSettingsPrivacy$sections$0i4$En implements TranslationsSettingsPrivacy$sections$0i4$Fr {
	_TranslationsSettingsPrivacy$sections$0i4$En._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Exports and backups';
	@override String get text => 'The files you export are saved where you choose. They are not encrypted and contain the places of your fill-ups: share them with care. If Android backup is turned on on your phone, it may copy the data of the app to your Google account.';
}

// Path: settings.privacy.sections.5
class _TranslationsSettingsPrivacy$sections$0i5$En implements TranslationsSettingsPrivacy$sections$0i5$Fr {
	_TranslationsSettingsPrivacy$sections$0i5$En._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Retention and deletion';
	@override String get text => 'Your data is kept until you delete it: a fill-up from the history, or everything from Settings > Data. Uninstalling the app also erases it from the phone. Exported files and Android backups must be deleted separately.';
}

// Path: settings.privacy.sections.6
class _TranslationsSettingsPrivacy$sections$0i6$En implements TranslationsSettingsPrivacy$sections$0i6$Fr {
	_TranslationsSettingsPrivacy$sections$0i6$En._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Security';
	@override String get text => 'The data is saved in the private storage of the app, which other apps cannot access. The map is downloaded over an encrypted connection (HTTPS).';
}

// Path: settings.privacy.sections.7
class _TranslationsSettingsPrivacy$sections$0i7$En implements TranslationsSettingsPrivacy$sections$0i7$Fr {
	_TranslationsSettingsPrivacy$sections$0i7$En._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Google Play';
	@override String get text => 'If you install the app from Google Play, Google may give the developer statistics and crash reports that do not identify you, depending on the settings of your phone.';
}

// Path: settings.privacy.sections.8
class _TranslationsSettingsPrivacy$sections$0i8$En implements TranslationsSettingsPrivacy$sections$0i8$Fr {
	_TranslationsSettingsPrivacy$sections$0i8$En._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Contact and changes';
	@override String get text => 'The developer of Asek is Timothee-VIARD on GitHub. For any question about your data: https://github.com/Timothee-VIARD/StatisFuel/issues\nThis page is public: do not write personal information there. If this policy changes, the new version and its date will be shown here.';
}

// Path: consumption.place.permission
class _TranslationsConsumptionPlacePermissionEn implements TranslationsConsumptionPlacePermissionFr {
	_TranslationsConsumptionPlacePermissionEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Use your location?';
	@override String get text => 'Your location is used to fill in the place of the fill-up and to show it on the map. It is only read when you add or edit a fill-up, and saved on your phone. The Android address service receives it to find the address.\n\nOnce access is allowed, the place will be filled in automatically for each new fill-up.';
	@override String get accept => 'Continue';
	@override String get refuse => 'Not now';
}

// Path: statistics.chart.kind
class _TranslationsStatisticsChartKindEn implements TranslationsStatisticsChartKindFr {
	_TranslationsStatisticsChartKindEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get line => 'Line';
	@override String get bar => 'Bars';
}

// Path: statistics.chart.styles
class _TranslationsStatisticsChartStylesEn implements TranslationsStatisticsChartStylesFr {
	_TranslationsStatisticsChartStylesEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get main => 'Main';
	@override String get light => 'Subtle';
}

// Path: statistics.chart.metrics
class _TranslationsStatisticsChartMetricsEn implements TranslationsStatisticsChartMetricsFr {
	_TranslationsStatisticsChartMetricsEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get litersPer100km => 'Consumption';
	@override String get costPerKm => 'Cost per km';
	@override String get pricePerLiter => 'Price per liter';
	@override String get totalPrice => 'Spending';
	@override String get liters => 'Volume';
	@override String get distance => 'Distance';
	@override String get fillUps => 'Number of fill-ups';
}

// Path: statistics.chart.aggregations
class _TranslationsStatisticsChartAggregationsEn implements TranslationsStatisticsChartAggregationsFr {
	_TranslationsStatisticsChartAggregationsEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get perFillUp => 'Per fill-up';
	@override String get monthlySum => 'Monthly total';
	@override String get monthlyAverage => 'Monthly average';
}

// Path: statistics.chart.seriesLabel
class _TranslationsStatisticsChartSeriesLabelEn implements TranslationsStatisticsChartSeriesLabelFr {
	_TranslationsStatisticsChartSeriesLabelEn._(this._root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String movingAverage({required Object metric, required Object count}) => '${metric} (avg. of ${count} fill-ups)';
	@override String monthlySum({required Object metric}) => '${metric} (total/month)';
	@override String monthlyAverage({required Object metric}) => '${metric} (avg./month)';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsEn {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'app_title' => 'Asek',
			'global.loading' => 'Loading...',
			'global.forms.required' => 'This field is required',
			'global.forms.invalid' => 'This field is invalid',
			'global.forms.save' => 'Save',
			'global.forms.cancel' => 'Cancel',
			'global.forms.success' => 'Saved successfully',
			'global.forms.error' => 'An error occurred',
			'global.forms.notSpecified' => 'Not specified',
			'global.date.noDate' => 'Unknown date',
			'global.date.formatReadable' => 'd MMMM yyyy',
			'global.date.monthFormat' => 'MMMM',
			'global.date.monthShortFormat' => 'MMM',
			'global.date.monthYearFormat' => 'MMMM yyyy',
			'global.tiles.restoreDefaults' => 'Restore default tiles',
			'global.tiles.deleteAll' => 'Delete all tiles',
			'global.confirm' => 'Confirm',
			'global.delete' => 'Delete',
			'global.deleteAll' => 'Delete all',
			'global.yes' => 'Yes',
			'global.no' => 'No',
			'global.csv.saveTitle' => 'Save the CSV file',
			'global.csv.exportCancelled' => 'Export cancelled',
			'global.csv.importCancelled' => 'No file selected',
			'global.loadError' => 'Your fill-ups could not be read.',
			'global.retry' => 'Try again',
			'settings.title' => 'Settings',
			'settings.appearance' => 'Appearance',
			'settings.changeTheme' => 'Change theme',
			'settings.themes.system' => 'System',
			'settings.themes.light' => 'Light',
			'settings.themes.dark' => 'Dark',
			'settings.region' => 'Language and region',
			'settings.language' => 'Language',
			'settings.dateFormat' => 'Date format',
			'settings.currency' => 'Currency',
			'settings.automatic' => 'Automatic',
			'settings.automaticValue' => ({required Object value}) => 'Automatic (${value})',
			'settings.languageHint' => 'Automatic: language of the phone.',
			'settings.dateFormatHint' => 'Automatic: follows the language.',
			'settings.currencyHint' => 'Automatic: follows the region of the phone. Amounts already entered are not converted.',
			'settings.data.title' => 'Data',
			'settings.data.exportProfile' => 'Export full profile',
			'settings.data.exportProfileHint' => 'Fill-ups, tiles and settings, to get everything back after reinstalling.',
			'settings.data.importProfile' => 'Import a profile',
			'settings.data.importProfileHint' => 'Replaces all current data.',
			'settings.data.exportFillUps' => 'Export fill-ups',
			'settings.data.exportFillUpsHint' => 'CSV file, readable in a spreadsheet.',
			'settings.data.importFillUps' => 'Import fill-ups',
			'settings.data.importFillUpsHint' => 'Adds the fill-ups of a CSV file to those of the app.',
			'settings.data.deleteFillUps' => 'Delete all fill-ups',
			'settings.data.deleteFillUpsHint' => 'Keeps the tiles and the settings.',
			'settings.data.reset' => 'Reset the app',
			'settings.data.resetHint' => 'Erases the fill-ups, tiles and settings.',
			'settings.data.importConfirm' => ({required Object date, required Object count, required Object current}) => 'Profile of ${date}, with ${count} fill-ups. It will replace your current data: ${current} fill-ups, tiles and settings.',
			'settings.data.replace' => 'Replace',
			'settings.data.resetConfirm' => 'Permanently erase all your fill-ups, tiles and settings? Consider exporting your profile first.',
			'settings.data.resetAction' => 'Reset',
			'settings.data.profileExported' => 'Profile exported',
			'settings.data.profileImported' => 'Profile imported',
			'settings.data.resetDone' => 'App reset',
			'settings.data.invalidProfile' => 'This file is not a valid Asek profile.',
			'settings.data.newerProfile' => 'This profile comes from a newer version: update the app.',
			'settings.data.csvImport.added' => ({required Object added}) => 'Fill-ups imported: ${added}',
			'settings.data.csvImport.addedAndSkipped' => ({required Object added, required Object skipped}) => 'Fill-ups imported: ${added}. Already there, skipped: ${skipped}.',
			'settings.data.csvImport.nothingNew' => 'Every fill-up of this file is already in the app.',
			'settings.data.csvImport.noFillUp' => 'This file does not contain any fill-up.',
			'settings.data.csvImport.invalidFile' => 'This file is not an Asek fill-up export, or its columns have changed. Nothing was imported.',
			'settings.data.csvImport.invalidLine' => ({required Object line, required Object value}) => 'Line ${line} cannot be read: "${value}". Nothing was imported.',
			'settings.privacy.section' => 'Privacy',
			'settings.privacy.title' => 'Privacy policy',
			'settings.privacy.hint' => 'What the app does with your data.',
			'settings.privacy.updated' => 'Last updated: 24 December 2026',
			'settings.privacy.sections.0.title' => 'Your data stays on your phone',
			'settings.privacy.sections.0.text' => 'Your fill-ups (date, price, volume, distance, mileage, place) and your settings are saved on your phone. Asek has no account, no advertising and no analytics. The app does not send your data to the developer, who has no server to receive it.',
			'settings.privacy.sections.1.title' => 'Your location',
			'settings.privacy.sections.1.text' => 'Location is optional: you can type the address yourself or leave the place empty. If you allow it, it is only read while the form of a fill-up is open, to fill in its place, never in the background. You can withdraw this permission in the Android settings.',
			'settings.privacy.sections.2.title' => 'Address search',
			'settings.privacy.sections.2.text' => 'To find an address from a location, or the other way round, the app sends that location or address to the Android address service, usually provided by Google, which handles it under its own privacy policy.',
			'settings.privacy.sections.3.title' => 'The map',
			'settings.privacy.sections.3.text' => 'The map of fill-up locations is downloaded from the OpenStreetMap servers. As with any website, they receive your IP address, the name of the app and the map areas displayed, but not the list of your fill-ups. Their policy: https://osmfoundation.org/wiki/Privacy_Policy',
			'settings.privacy.sections.4.title' => 'Exports and backups',
			'settings.privacy.sections.4.text' => 'The files you export are saved where you choose. They are not encrypted and contain the places of your fill-ups: share them with care. If Android backup is turned on on your phone, it may copy the data of the app to your Google account.',
			'settings.privacy.sections.5.title' => 'Retention and deletion',
			'settings.privacy.sections.5.text' => 'Your data is kept until you delete it: a fill-up from the history, or everything from Settings > Data. Uninstalling the app also erases it from the phone. Exported files and Android backups must be deleted separately.',
			'settings.privacy.sections.6.title' => 'Security',
			'settings.privacy.sections.6.text' => 'The data is saved in the private storage of the app, which other apps cannot access. The map is downloaded over an encrypted connection (HTTPS).',
			'settings.privacy.sections.7.title' => 'Google Play',
			'settings.privacy.sections.7.text' => 'If you install the app from Google Play, Google may give the developer statistics and crash reports that do not identify you, depending on the settings of your phone.',
			'settings.privacy.sections.8.title' => 'Contact and changes',
			'settings.privacy.sections.8.text' => 'The developer of Asek is Timothee-VIARD on GitHub. For any question about your data: https://github.com/Timothee-VIARD/StatisFuel/issues\nThis page is public: do not write personal information there. If this policy changes, the new version and its date will be shown here.',
			'unit.distance' => 'km',
			'unit.volume' => 'L',
			'unit.litersPer100km' => 'L/100km',
			'unit.fillUps' => 'fill-ups',
			'consumption.warningDeleteAll' => 'Are you sure you want to delete all fill-ups?',
			'consumption.noData' => 'Your fill-ups will appear here.',
			'consumption.totalPrice' => 'Total price',
			'consumption.volume' => 'Volume',
			'consumption.liters' => 'Liters',
			'consumption.distance' => 'Distance',
			'consumption.mileage' => 'Mileage',
			'consumption.pricePerLiter' => 'Price/Liter',
			'consumption.modify' => 'Edit',
			'consumption.place.label' => 'Place',
			'consumption.place.utiliserMaPositionActuelle' => 'Use my current location',
			'consumption.place.hint' => 'Address or city',
			'consumption.place.unavailable' => 'Location unavailable, you can type the address.',
			'consumption.place.notFound' => 'Address not found: it will be saved as is.',
			'consumption.place.permission.title' => 'Use your location?',
			'consumption.place.permission.text' => 'Your location is used to fill in the place of the fill-up and to show it on the map. It is only read when you add or edit a fill-up, and saved on your phone. The Android address service receives it to find the address.\n\nOnce access is allowed, the place will be filled in automatically for each new fill-up.',
			'consumption.place.permission.accept' => 'Continue',
			'consumption.place.permission.refuse' => 'Not now',
			'consumption.date' => 'Date',
			'consumption.newConsumption' => 'New fill-up',
			'consumption.form.newTitle' => 'New fill-up',
			'consumption.form.editTitle' => 'Edit fill-up',
			'consumption.form.close' => 'Close',
			'consumption.form.fuel' => 'Fuel',
			'consumption.form.trip' => 'Trip',
			'consumption.form.computed' => 'Calculated',
			'consumption.form.partialHint' => 'The tank was not filled to the top',
			'consumption.form.partialPending' => 'The consumption will be calculated at the next full tank.',
			'consumption.form.partialIncluded' => 'Includes the previous partial fill-ups',
			'consumption.form.previousMileage' => ({required Object value}) => 'Previous reading: ${value}',
			'consumption.form.deleteConfirm' => ({required Object date}) => 'Delete the fill-up of ${date}?',
			'consumption.form.discardConfirm' => 'Close without saving your changes?',
			'consumption.form.discard' => 'Don\'t save',
			'consumption.form.saveError' => 'The fill-up could not be saved. What you typed is still here: try again.',
			'consumption.incomplete' => 'Incomplete fill-up',
			'consumption.partial' => 'Partial fill-up',
			'dashboard.title' => 'Dashboard',
			'dashboard.averageConsumption' => 'Average consumption',
			'dashboard.averageCostPerKm' => 'Average cost per km',
			'dashboard.addConsumption' => 'Add a fill-up',
			'dashboard.lastConsumptionInfo' => 'Last fill-up details',
			'dashboard.averageDistanceBetweenFillUps' => 'Average distance between fill-ups',
			'dashboard.estimatedDistanceBeforeNextFillUp' => 'Estimated distance before next fill-up',
			'dashboard.distanceDriven' => 'Distance driven',
			'dashboard.expense' => 'Spending',
			'dashboard.fillUps' => 'Number of fill-ups',
			'dashboard.date' => 'Date',
			'dashboard.literPrice' => 'Price per liter',
			'dashboard.volume' => 'Volume',
			'dashboard.cost' => 'Cost',
			'dashboard.distance' => 'Distance',
			'dashboard.consumption' => 'Consumption',
			'dashboard.quickAction' => 'Quick action',
			'dashboard.info' => 'Information',
			'dashboard.comparedToAverage' => ({required Object period}) => 'compared to the average ${period}',
			'dashboard.edit.title' => 'Edit dashboard',
			'dashboard.edit.period' => 'Period of the metrics',
			'dashboard.edit.done' => 'Done',
			'dashboard.edit.deleteAllConfirm' => 'Delete all the tiles of the dashboard? You can add them again or restore the default tiles.',
			'dashboard.edit.cards' => 'Displayed cards',
			'dashboard.edit.cardsHint' => 'Drag a card to move it.',
			'dashboard.edit.available' => 'Cards to add',
			'dashboard.edit.allAdded' => 'All the cards are displayed.',
			'dashboard.edit.empty' => 'No card displayed',
			'dashboard.edit.add' => 'Add the card',
			'dashboard.edit.remove' => 'Remove the card',
			'dashboard.edit.expand' => 'Expand to two columns',
			'dashboard.edit.shrink' => 'Shrink to one column',
			'dashboard.welcome.title' => 'Welcome!',
			'dashboard.welcome.text' => 'Log each fill-up, the app works out the rest.',
			'dashboard.welcome.consumption' => 'Your fuel consumption, fill-up after fill-up',
			'dashboard.welcome.costs' => 'What each kilometre really costs you',
			'dashboard.welcome.privacy' => 'Your fill-ups stay on your phone, no account needed',
			'dashboard.welcome.addFirst' => 'Add my first fill-up',
			'dashboard.welcome.importProfile' => 'I already have an exported profile',
			'history.title' => 'History',
			'history.messages.updated' => 'Fill-up updated',
			'history.messages.deleted' => 'Fill-up deleted',
			'history.messages.deletedAll' => 'All fill-ups deleted',
			'history.messages.exported' => 'CSV export complete',
			'history.messages.deleteError' => 'The fill-up could not be deleted.',
			'history.filters.title' => 'Filter',
			'history.filters.allDates' => 'All dates',
			'history.filters.station' => 'Station',
			'history.filters.showAllStations' => ({required Object count}) => 'Show all ${count} stations',
			'history.filters.reset' => 'Reset',
			'history.filters.apply' => ({required Object count}) => 'Show results (${count})',
			'history.filters.results' => ({required Object count, required Object total}) => 'Results: ${count} of ${total}',
			'history.filters.noResults' => 'No fill-up matches the filters',
			'history.calendar.show' => 'Calendar view',
			'history.calendar.showList' => 'List view',
			'history.calendar.empty' => 'No fill-ups this month',
			'period.threeMonths' => '3 months',
			'period.sixMonths' => '6 months',
			'period.oneYear' => '1 year',
			'period.all' => 'All',
			'period.range.threeMonths' => 'over 3 months',
			'period.range.sixMonths' => 'over 6 months',
			'period.range.oneYear' => 'over 1 year',
			'period.range.all' => 'since the beginning',
			'statistics.title' => 'Statistics',
			'statistics.average' => 'Average',
			'statistics.noDataForPeriod' => 'No data for this period',
			'statistics.consumptionChart.title' => 'Consumption (L/100km)',
			'statistics.consumptionChart.fillUp' => 'Fill-up',
			'statistics.consumptionChart.movingAverage' => ({required Object count}) => 'Average over ${count} fill-ups',
			'statistics.expensesChart.title' => 'Monthly spending',
			'statistics.pricePerLiterChart.title' => 'Price per liter',
			'statistics.costPerKmChart.title' => 'Cost per km',
			'statistics.edit.title' => 'Edit statistics',
			'statistics.edit.hint' => 'Drag a tile to move it.',
			'statistics.edit.deleteAllConfirm' => 'Delete all the tiles of the page, including your charts? You can restore the default tiles.',
			'statistics.edit.done' => 'Done',
			'statistics.monthlyComparison.title' => 'Monthly comparison',
			'statistics.monthlyComparison.subtitle' => 'Spending of the last full month, compared to the previous year',
			'statistics.monthlyComparison.notEnoughData' => 'No comparison yet: no spending in one of the two months',
			'statistics.bestWorstFillUp.title' => 'Best and worst fill-up',
			'statistics.bestWorstFillUp.best' => 'Best',
			'statistics.bestWorstFillUp.worst' => 'Worst',
			'statistics.bestWorstFillUp.notEnoughData' => 'At least two fill-ups are needed for this period',
			'statistics.chart.add' => 'Add a chart',
			'statistics.chart.newTitle' => 'New chart',
			'statistics.chart.editTitle' => 'Edit chart',
			'statistics.chart.preview' => 'Preview',
			'statistics.chart.title' => 'Title',
			'statistics.chart.titleHint' => 'E.g. Price per liter',
			'statistics.chart.type' => 'Type',
			'statistics.chart.kind.line' => 'Line',
			'statistics.chart.kind.bar' => 'Bars',
			'statistics.chart.data' => 'Data',
			'statistics.chart.addSeries' => 'Add data',
			'statistics.chart.removeSeries' => 'Remove this data',
			'statistics.chart.metric' => 'Data',
			'statistics.chart.aggregation' => 'Grouping',
			'statistics.chart.movingAverage' => 'Moving average',
			'statistics.chart.movingAverageNone' => 'None',
			'statistics.chart.movingAverageCount' => ({required Object count}) => 'Over ${count} fill-ups',
			'statistics.chart.style' => 'Style',
			'statistics.chart.styles.main' => 'Main',
			'statistics.chart.styles.light' => 'Subtle',
			'statistics.chart.color' => 'Color',
			'statistics.chart.options' => 'Options',
			'statistics.chart.averageLine' => 'Average line',
			'statistics.chart.yFromZero' => 'Vertical axis starts at 0',
			'statistics.chart.trend' => 'Trend line',
			'statistics.chart.separateScale' => 'Separate scale (right axis)',
			'statistics.chart.separateScaleForced' => 'Different unit from the first data',
			'statistics.chart.leftAxisName' => 'Left axis name',
			'statistics.chart.rightAxisName' => 'Right axis name',
			'statistics.chart.axisNameHelper' => 'Optional: automatic name when empty',
			'statistics.chart.trendLegend' => ({required Object value}) => 'Trend: ${value} / month',
			'statistics.chart.save' => 'Save',
			'statistics.chart.edit' => 'Edit',
			'statistics.chart.deleteConfirm' => ({required Object title}) => 'Delete the chart “${title}”?',
			'statistics.chart.noCharts' => 'No tiles',
			'statistics.chart.metrics.litersPer100km' => 'Consumption',
			'statistics.chart.metrics.costPerKm' => 'Cost per km',
			'statistics.chart.metrics.pricePerLiter' => 'Price per liter',
			'statistics.chart.metrics.totalPrice' => 'Spending',
			'statistics.chart.metrics.liters' => 'Volume',
			'statistics.chart.metrics.distance' => 'Distance',
			'statistics.chart.metrics.fillUps' => 'Number of fill-ups',
			'statistics.chart.aggregations.perFillUp' => 'Per fill-up',
			'statistics.chart.aggregations.monthlySum' => 'Monthly total',
			'statistics.chart.aggregations.monthlyAverage' => 'Monthly average',
			'statistics.chart.seriesLabel.movingAverage' => ({required Object metric, required Object count}) => '${metric} (avg. of ${count} fill-ups)',
			'statistics.chart.seriesLabel.monthlySum' => ({required Object metric}) => '${metric} (total/month)',
			'statistics.chart.seriesLabel.monthlyAverage' => ({required Object metric}) => '${metric} (avg./month)',
			'statistics.stationsRanking.title' => 'Cheapest stations',
			'statistics.stationsRanking.notEnoughData' => 'At least two located stations with a price are needed for this period',
			'statistics.stationsRanking.showAll' => ({required Object count}) => 'Show all (${count})',
			'statistics.stationsRanking.showLess' => 'Show less',
			'statistics.stationsRanking.fillUps' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} fill-up', other: '${n} fill-ups', ), 
			'statistics.stationsMap.title' => 'Map of fill-up locations',
			'statistics.stationsMap.empty' => 'No fill-up with a location in this period',
			'statistics.stationsMap.offline' => 'The map cannot be loaded offline',
			'statistics.stationsMap.partiallyOffline' => 'Offline: incomplete map',
			'statistics.stationsMap.unavailable' => 'The map is currently unavailable',
			'statistics.stationsMap.retry' => 'Try again',
			'statistics.stationsMap.open' => 'Open the map in full screen',
			'statistics.stationsMap.averagePrice' => 'Average price',
			'statistics.stationsMap.lastFillUp' => 'Last fill-up',
			'statistics.noFillUp' => 'Your statistics will appear here after your first fill-up.',
			_ => null,
		};
	}
}
