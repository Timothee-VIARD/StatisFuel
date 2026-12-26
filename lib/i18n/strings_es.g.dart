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
class TranslationsEs with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsEs({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.es,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <es>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	late final TranslationsEs _root = this; // ignore: unused_field

	@override 
	TranslationsEs $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsEs(meta: meta ?? this.$meta);

	// Translations
	@override String get app_title => 'Asek';
	@override late final _TranslationsGlobalEs global = _TranslationsGlobalEs._(_root);
	@override late final _TranslationsSettingsEs settings = _TranslationsSettingsEs._(_root);
	@override late final _TranslationsUnitEs unit = _TranslationsUnitEs._(_root);
	@override late final _TranslationsConsumptionEs consumption = _TranslationsConsumptionEs._(_root);
	@override late final _TranslationsDashboardEs dashboard = _TranslationsDashboardEs._(_root);
	@override late final _TranslationsHistoryEs history = _TranslationsHistoryEs._(_root);
	@override late final _TranslationsPeriodEs period = _TranslationsPeriodEs._(_root);
	@override late final _TranslationsStatisticsEs statistics = _TranslationsStatisticsEs._(_root);
}

// Path: global
class _TranslationsGlobalEs implements TranslationsGlobalFr {
	_TranslationsGlobalEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get loading => 'Cargando...';
	@override late final _TranslationsGlobalFormsEs forms = _TranslationsGlobalFormsEs._(_root);
	@override late final _TranslationsGlobalDateEs date = _TranslationsGlobalDateEs._(_root);
	@override late final _TranslationsGlobalTilesEs tiles = _TranslationsGlobalTilesEs._(_root);
	@override String get confirm => 'Confirmar';
	@override String get delete => 'Eliminar';
	@override String get deleteAll => 'Eliminar todo';
	@override String get yes => 'Sí';
	@override String get no => 'No';
	@override late final _TranslationsGlobalCsvEs csv = _TranslationsGlobalCsvEs._(_root);
	@override String get loadError => 'No se han podido leer tus repostajes.';
	@override String get retry => 'Reintentar';
}

// Path: settings
class _TranslationsSettingsEs implements TranslationsSettingsFr {
	_TranslationsSettingsEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ajustes';
	@override String get appearance => 'Apariencia';
	@override String get changeTheme => 'Cambiar el tema';
	@override late final _TranslationsSettingsThemesEs themes = _TranslationsSettingsThemesEs._(_root);
	@override String get region => 'Idioma y región';
	@override String get language => 'Idioma';
	@override String get dateFormat => 'Formato de fecha';
	@override String get currency => 'Moneda';
	@override String get automatic => 'Automático';
	@override String automaticValue({required Object value}) => 'Automático (${value})';
	@override String get languageHint => 'Automático: idioma del teléfono.';
	@override String get dateFormatHint => 'Automático: sigue el idioma.';
	@override String get currencyHint => 'Automático: sigue la región del teléfono. Los importes ya introducidos no se convierten.';
	@override late final _TranslationsSettingsDataEs data = _TranslationsSettingsDataEs._(_root);
	@override late final _TranslationsSettingsPrivacyEs privacy = _TranslationsSettingsPrivacyEs._(_root);
}

// Path: unit
class _TranslationsUnitEs implements TranslationsUnitFr {
	_TranslationsUnitEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get distance => 'km';
	@override String get volume => 'L';
	@override String get litersPer100km => 'L/100km';
	@override String get fillUps => 'repostajes';
}

// Path: consumption
class _TranslationsConsumptionEs implements TranslationsConsumptionFr {
	_TranslationsConsumptionEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get warningDeleteAll => '¿Seguro que quieres eliminar todos los repostajes?';
	@override String get noData => 'Tus repostajes aparecerán aquí.';
	@override String get totalPrice => 'Precio total';
	@override String get volume => 'Volumen';
	@override String get liters => 'Litros';
	@override String get distance => 'Distancia';
	@override String get mileage => 'Kilometraje';
	@override String get pricePerLiter => 'Precio/Litro';
	@override String get modify => 'Modificar';
	@override late final _TranslationsConsumptionPlaceEs place = _TranslationsConsumptionPlaceEs._(_root);
	@override String get date => 'Fecha';
	@override String get newConsumption => 'Nuevo repostaje';
	@override late final _TranslationsConsumptionFormEs form = _TranslationsConsumptionFormEs._(_root);
	@override String get incomplete => 'Repostaje incompleto';
	@override String get partial => 'Repostaje parcial';
}

// Path: dashboard
class _TranslationsDashboardEs implements TranslationsDashboardFr {
	_TranslationsDashboardEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Panel';
	@override String get averageConsumption => 'Consumo medio';
	@override String get averageCostPerKm => 'Coste medio por km';
	@override String get addConsumption => 'Añadir un repostaje';
	@override String get lastConsumptionInfo => 'Datos del último repostaje';
	@override String get averageDistanceBetweenFillUps => 'Distancia media entre repostajes';
	@override String get estimatedDistanceBeforeNextFillUp => 'Distancia estimada hasta el próximo repostaje';
	@override String get distanceDriven => 'Distancia recorrida';
	@override String get expense => 'Gasto';
	@override String get fillUps => 'Número de repostajes';
	@override String get date => 'Fecha';
	@override String get literPrice => 'Precio por litro';
	@override String get volume => 'Volumen';
	@override String get cost => 'Coste';
	@override String get distance => 'Distancia';
	@override String get consumption => 'Consumo';
	@override String get quickAction => 'Acción rápida';
	@override String get info => 'Información';
	@override String comparedToAverage({required Object period}) => 'respecto a la media ${period}';
	@override late final _TranslationsDashboardEditEs edit = _TranslationsDashboardEditEs._(_root);
	@override late final _TranslationsDashboardWelcomeEs welcome = _TranslationsDashboardWelcomeEs._(_root);
}

// Path: history
class _TranslationsHistoryEs implements TranslationsHistoryFr {
	_TranslationsHistoryEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Historial';
	@override late final _TranslationsHistoryMessagesEs messages = _TranslationsHistoryMessagesEs._(_root);
	@override late final _TranslationsHistoryFiltersEs filters = _TranslationsHistoryFiltersEs._(_root);
	@override late final _TranslationsHistoryCalendarEs calendar = _TranslationsHistoryCalendarEs._(_root);
}

// Path: period
class _TranslationsPeriodEs implements TranslationsPeriodFr {
	_TranslationsPeriodEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get threeMonths => '3 meses';
	@override String get sixMonths => '6 meses';
	@override String get oneYear => '1 año';
	@override String get all => 'Todo';
	@override late final _TranslationsPeriodRangeEs range = _TranslationsPeriodRangeEs._(_root);
}

// Path: statistics
class _TranslationsStatisticsEs implements TranslationsStatisticsFr {
	_TranslationsStatisticsEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Estadísticas';
	@override String get average => 'Media';
	@override String get noDataForPeriod => 'No hay datos en este período';
	@override late final _TranslationsStatisticsConsumptionChartEs consumptionChart = _TranslationsStatisticsConsumptionChartEs._(_root);
	@override late final _TranslationsStatisticsExpensesChartEs expensesChart = _TranslationsStatisticsExpensesChartEs._(_root);
	@override late final _TranslationsStatisticsPricePerLiterChartEs pricePerLiterChart = _TranslationsStatisticsPricePerLiterChartEs._(_root);
	@override late final _TranslationsStatisticsCostPerKmChartEs costPerKmChart = _TranslationsStatisticsCostPerKmChartEs._(_root);
	@override late final _TranslationsStatisticsEditEs edit = _TranslationsStatisticsEditEs._(_root);
	@override late final _TranslationsStatisticsMonthlyComparisonEs monthlyComparison = _TranslationsStatisticsMonthlyComparisonEs._(_root);
	@override late final _TranslationsStatisticsBestWorstFillUpEs bestWorstFillUp = _TranslationsStatisticsBestWorstFillUpEs._(_root);
	@override late final _TranslationsStatisticsChartEs chart = _TranslationsStatisticsChartEs._(_root);
	@override late final _TranslationsStatisticsStationsRankingEs stationsRanking = _TranslationsStatisticsStationsRankingEs._(_root);
	@override late final _TranslationsStatisticsStationsMapEs stationsMap = _TranslationsStatisticsStationsMapEs._(_root);
	@override String get noFillUp => 'Tus estadísticas aparecerán aquí después del primer repostaje.';
}

// Path: global.forms
class _TranslationsGlobalFormsEs implements TranslationsGlobalFormsFr {
	_TranslationsGlobalFormsEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get required => 'Este campo es obligatorio';
	@override String get invalid => 'Este campo no es válido';
	@override String get save => 'Guardar';
	@override String get cancel => 'Cancelar';
	@override String get success => 'Guardado correctamente';
	@override String get error => 'Se ha producido un error';
	@override String get notSpecified => 'Sin especificar';
}

// Path: global.date
class _TranslationsGlobalDateEs implements TranslationsGlobalDateFr {
	_TranslationsGlobalDateEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get noDate => 'Fecha desconocida';
	@override String get formatReadable => 'd \'de\' MMMM \'de\' yyyy';
	@override String get monthFormat => 'MMMM';
	@override String get monthShortFormat => 'MMM';
	@override String get monthYearFormat => 'MMMM \'de\' yyyy';
}

// Path: global.tiles
class _TranslationsGlobalTilesEs implements TranslationsGlobalTilesFr {
	_TranslationsGlobalTilesEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get restoreDefaults => 'Restaurar los bloques predeterminados';
	@override String get deleteAll => 'Eliminar todos los bloques';
}

// Path: global.csv
class _TranslationsGlobalCsvEs implements TranslationsGlobalCsvFr {
	_TranslationsGlobalCsvEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get saveTitle => 'Guardar el archivo CSV';
	@override String get exportCancelled => 'Exportación cancelada';
	@override String get importCancelled => 'Ningún archivo seleccionado';
}

// Path: settings.themes
class _TranslationsSettingsThemesEs implements TranslationsSettingsThemesFr {
	_TranslationsSettingsThemesEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get system => 'Sistema';
	@override String get light => 'Claro';
	@override String get dark => 'Oscuro';
}

// Path: settings.data
class _TranslationsSettingsDataEs implements TranslationsSettingsDataFr {
	_TranslationsSettingsDataEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Datos';
	@override String get exportProfile => 'Exportar el perfil completo';
	@override String get exportProfileHint => 'Repostajes, bloques y ajustes, para recuperarlo todo tras una reinstalación.';
	@override String get importProfile => 'Importar un perfil';
	@override String get importProfileHint => 'Sustituye todos los datos actuales.';
	@override String get exportFillUps => 'Exportar los repostajes';
	@override String get exportFillUpsHint => 'Archivo CSV, legible en una hoja de cálculo.';
	@override String get importFillUps => 'Importar repostajes';
	@override String get importFillUpsHint => 'Añade los repostajes de un archivo CSV a los de la app.';
	@override String get deleteFillUps => 'Eliminar todos los repostajes';
	@override String get deleteFillUpsHint => 'Conserva los bloques y los ajustes.';
	@override String get reset => 'Restablecer la aplicación';
	@override String get resetHint => 'Borra los repostajes, los bloques y los ajustes.';
	@override String importConfirm({required Object date, required Object count, required Object current}) => 'Perfil del ${date}, con ${count} repostajes. Sustituirá tus datos actuales: ${current} repostajes, bloques y ajustes.';
	@override String get replace => 'Sustituir';
	@override String get resetConfirm => '¿Borrar definitivamente todos tus repostajes, bloques y ajustes? Recuerda exportar antes tu perfil.';
	@override String get resetAction => 'Restablecer';
	@override String get profileExported => 'Perfil exportado';
	@override String get profileImported => 'Perfil importado';
	@override String get resetDone => 'Aplicación restablecida';
	@override String get invalidProfile => 'Este archivo no es un perfil de Asek válido.';
	@override String get newerProfile => 'Este perfil procede de una versión más reciente: actualiza la app.';
	@override late final _TranslationsSettingsDataCsvImportEs csvImport = _TranslationsSettingsDataCsvImportEs._(_root);
}

// Path: settings.privacy
class _TranslationsSettingsPrivacyEs implements TranslationsSettingsPrivacyFr {
	_TranslationsSettingsPrivacyEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get section => 'Privacidad';
	@override String get title => 'Política de privacidad';
	@override String get hint => 'Qué hace la app con tus datos.';
	@override String get updated => 'Última actualización: 24 de diciembre de 2026';
	@override List<dynamic> get sections => [
		_TranslationsSettingsPrivacy$sections$0i0$Es._(_root),
		_TranslationsSettingsPrivacy$sections$0i1$Es._(_root),
		_TranslationsSettingsPrivacy$sections$0i2$Es._(_root),
		_TranslationsSettingsPrivacy$sections$0i3$Es._(_root),
		_TranslationsSettingsPrivacy$sections$0i4$Es._(_root),
		_TranslationsSettingsPrivacy$sections$0i5$Es._(_root),
		_TranslationsSettingsPrivacy$sections$0i6$Es._(_root),
		_TranslationsSettingsPrivacy$sections$0i7$Es._(_root),
		_TranslationsSettingsPrivacy$sections$0i8$Es._(_root),
	];
}

// Path: consumption.place
class _TranslationsConsumptionPlaceEs implements TranslationsConsumptionPlaceFr {
	_TranslationsConsumptionPlaceEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get label => 'Lugar';
	@override String get utiliserMaPositionActuelle => 'Usar mi ubicación actual';
	@override String get hint => 'Dirección o ciudad';
	@override String get unavailable => 'Ubicación no disponible, puedes escribir la dirección.';
	@override String get notFound => 'Dirección no encontrada: se guardará tal cual.';
	@override late final _TranslationsConsumptionPlacePermissionEs permission = _TranslationsConsumptionPlacePermissionEs._(_root);
}

// Path: consumption.form
class _TranslationsConsumptionFormEs implements TranslationsConsumptionFormFr {
	_TranslationsConsumptionFormEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get newTitle => 'Nuevo repostaje';
	@override String get editTitle => 'Modificar el repostaje';
	@override String get close => 'Cerrar';
	@override String get fuel => 'Combustible';
	@override String get trip => 'Trayecto';
	@override String get computed => 'Calculado';
	@override String get partialHint => 'El depósito no se llenó del todo';
	@override String get partialPending => 'El consumo se calculará cuando vuelvas a llenar el depósito.';
	@override String get partialIncluded => 'Incluye los repostajes parciales anteriores';
	@override String previousMileage({required Object value}) => 'Lectura anterior: ${value}';
	@override String deleteConfirm({required Object date}) => '¿Eliminar el repostaje del ${date}?';
	@override String get discardConfirm => '¿Cerrar sin guardar los cambios?';
	@override String get discard => 'No guardar';
	@override String get saveError => 'No se ha podido guardar el repostaje. Tus datos siguen aquí: inténtalo de nuevo.';
}

// Path: dashboard.edit
class _TranslationsDashboardEditEs implements TranslationsDashboardEditFr {
	_TranslationsDashboardEditEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Modificar el panel';
	@override String get period => 'Período de las métricas';
	@override String get done => 'Listo';
	@override String get deleteAllConfirm => '¿Eliminar todos los bloques del panel? Podrás volver a añadirlos o restaurar los predeterminados.';
	@override String get cards => 'Tarjetas mostradas';
	@override String get cardsHint => 'Arrastra una tarjeta para moverla.';
	@override String get available => 'Tarjetas para añadir';
	@override String get allAdded => 'Se muestran todas las tarjetas.';
	@override String get empty => 'Ninguna tarjeta mostrada';
	@override String get add => 'Añadir la tarjeta';
	@override String get remove => 'Quitar la tarjeta';
	@override String get expand => 'Ampliar a dos columnas';
	@override String get shrink => 'Reducir a una columna';
}

// Path: dashboard.welcome
class _TranslationsDashboardWelcomeEs implements TranslationsDashboardWelcomeFr {
	_TranslationsDashboardWelcomeEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => '¡Te damos la bienvenida!';
	@override String get text => 'Anota cada repostaje, la app calcula el resto.';
	@override String get consumption => 'Tu consumo, repostaje tras repostaje';
	@override String get costs => 'Lo que te cuesta de verdad cada kilómetro';
	@override String get privacy => 'Tus repostajes se quedan en tu teléfono, sin cuenta';
	@override String get addFirst => 'Añadir mi primer repostaje';
	@override String get importProfile => 'Ya tengo un perfil exportado';
}

// Path: history.messages
class _TranslationsHistoryMessagesEs implements TranslationsHistoryMessagesFr {
	_TranslationsHistoryMessagesEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get updated => 'Repostaje actualizado';
	@override String get deleted => 'Repostaje eliminado';
	@override String get deletedAll => 'Todos los repostajes eliminados';
	@override String get exported => 'Exportación CSV completada';
	@override String get deleteError => 'No se ha podido eliminar el repostaje.';
}

// Path: history.filters
class _TranslationsHistoryFiltersEs implements TranslationsHistoryFiltersFr {
	_TranslationsHistoryFiltersEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Filtrar';
	@override String get allDates => 'Todas las fechas';
	@override String get station => 'Gasolinera';
	@override String showAllStations({required Object count}) => 'Mostrar las ${count} gasolineras';
	@override String get reset => 'Restablecer';
	@override String apply({required Object count}) => 'Ver resultados (${count})';
	@override String results({required Object count, required Object total}) => 'Resultados: ${count} de ${total}';
	@override String get noResults => 'Ningún repostaje coincide con los filtros';
}

// Path: history.calendar
class _TranslationsHistoryCalendarEs implements TranslationsHistoryCalendarFr {
	_TranslationsHistoryCalendarEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get show => 'Vista de calendario';
	@override String get showList => 'Vista de lista';
	@override String get empty => 'Ningún repostaje este mes';
}

// Path: period.range
class _TranslationsPeriodRangeEs implements TranslationsPeriodRangeFr {
	_TranslationsPeriodRangeEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get threeMonths => 'en 3 meses';
	@override String get sixMonths => 'en 6 meses';
	@override String get oneYear => 'en 1 año';
	@override String get all => 'desde el principio';
}

// Path: statistics.consumptionChart
class _TranslationsStatisticsConsumptionChartEs implements TranslationsStatisticsConsumptionChartFr {
	_TranslationsStatisticsConsumptionChartEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Consumo (L/100km)';
	@override String get fillUp => 'Repostaje';
	@override String movingAverage({required Object count}) => 'Media de ${count} repostajes';
}

// Path: statistics.expensesChart
class _TranslationsStatisticsExpensesChartEs implements TranslationsStatisticsExpensesChartFr {
	_TranslationsStatisticsExpensesChartEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Gastos mensuales';
}

// Path: statistics.pricePerLiterChart
class _TranslationsStatisticsPricePerLiterChartEs implements TranslationsStatisticsPricePerLiterChartFr {
	_TranslationsStatisticsPricePerLiterChartEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Precio por litro';
}

// Path: statistics.costPerKmChart
class _TranslationsStatisticsCostPerKmChartEs implements TranslationsStatisticsCostPerKmChartFr {
	_TranslationsStatisticsCostPerKmChartEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Coste por km';
}

// Path: statistics.edit
class _TranslationsStatisticsEditEs implements TranslationsStatisticsEditFr {
	_TranslationsStatisticsEditEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Modificar las estadísticas';
	@override String get hint => 'Arrastra un bloque para moverlo.';
	@override String get deleteAllConfirm => '¿Eliminar todos los bloques de la página, incluidos tus gráficos? Podrás restaurar los bloques predeterminados.';
	@override String get done => 'Listo';
}

// Path: statistics.monthlyComparison
class _TranslationsStatisticsMonthlyComparisonEs implements TranslationsStatisticsMonthlyComparisonFr {
	_TranslationsStatisticsMonthlyComparisonEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Comparación mensual';
	@override String get subtitle => 'Gasto del último mes completo, comparado con el año anterior';
	@override String get notEnoughData => 'Aún no hay comparación: ningún gasto en uno de los dos meses';
}

// Path: statistics.bestWorstFillUp
class _TranslationsStatisticsBestWorstFillUpEs implements TranslationsStatisticsBestWorstFillUpFr {
	_TranslationsStatisticsBestWorstFillUpEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mejor y peor repostaje';
	@override String get best => 'Mejor';
	@override String get worst => 'Peor';
	@override String get notEnoughData => 'Se necesitan al menos dos repostajes en este período';
}

// Path: statistics.chart
class _TranslationsStatisticsChartEs implements TranslationsStatisticsChartFr {
	_TranslationsStatisticsChartEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get add => 'Añadir un gráfico';
	@override String get newTitle => 'Nuevo gráfico';
	@override String get editTitle => 'Modificar el gráfico';
	@override String get preview => 'Vista previa';
	@override String get title => 'Título';
	@override String get titleHint => 'Ej.: Precio por litro';
	@override String get type => 'Tipo';
	@override late final _TranslationsStatisticsChartKindEs kind = _TranslationsStatisticsChartKindEs._(_root);
	@override String get data => 'Datos';
	@override String get addSeries => 'Añadir un dato';
	@override String get removeSeries => 'Quitar este dato';
	@override String get metric => 'Dato';
	@override String get aggregation => 'Agrupación';
	@override String get movingAverage => 'Media móvil';
	@override String get movingAverageNone => 'Ninguna';
	@override String movingAverageCount({required Object count}) => 'De ${count} repostajes';
	@override String get style => 'Estilo';
	@override late final _TranslationsStatisticsChartStylesEs styles = _TranslationsStatisticsChartStylesEs._(_root);
	@override String get color => 'Color';
	@override String get options => 'Opciones';
	@override String get averageLine => 'Línea de media';
	@override String get yFromZero => 'Eje vertical desde 0';
	@override String get trend => 'Línea de tendencia';
	@override String get separateScale => 'Escala separada (eje derecho)';
	@override String get separateScaleForced => 'Unidad distinta a la del primer dato';
	@override String get leftAxisName => 'Nombre del eje izquierdo';
	@override String get rightAxisName => 'Nombre del eje derecho';
	@override String get axisNameHelper => 'Opcional: nombre automático si está vacío';
	@override String trendLegend({required Object value}) => 'Tendencia: ${value} / mes';
	@override String get save => 'Guardar';
	@override String get edit => 'Modificar';
	@override String deleteConfirm({required Object title}) => '¿Eliminar el gráfico «${title}»?';
	@override String get noCharts => 'Ningún bloque';
	@override late final _TranslationsStatisticsChartMetricsEs metrics = _TranslationsStatisticsChartMetricsEs._(_root);
	@override late final _TranslationsStatisticsChartAggregationsEs aggregations = _TranslationsStatisticsChartAggregationsEs._(_root);
	@override late final _TranslationsStatisticsChartSeriesLabelEs seriesLabel = _TranslationsStatisticsChartSeriesLabelEs._(_root);
}

// Path: statistics.stationsRanking
class _TranslationsStatisticsStationsRankingEs implements TranslationsStatisticsStationsRankingFr {
	_TranslationsStatisticsStationsRankingEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Gasolineras más baratas';
	@override String get notEnoughData => 'Se necesitan al menos dos gasolineras localizadas con un precio en este período';
	@override String showAll({required Object count}) => 'Mostrar todo (${count})';
	@override String get showLess => 'Mostrar menos';
	@override String fillUps({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n,
		one: '${n} repostaje',
		other: '${n} repostajes',
	);
}

// Path: statistics.stationsMap
class _TranslationsStatisticsStationsMapEs implements TranslationsStatisticsStationsMapFr {
	_TranslationsStatisticsStationsMapEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mapa de los repostajes';
	@override String get empty => 'Ningún repostaje con ubicación en este período';
	@override String get offline => 'No se puede cargar el mapa sin conexión';
	@override String get partiallyOffline => 'Sin conexión: mapa incompleto';
	@override String get unavailable => 'El mapa no está disponible en este momento';
	@override String get retry => 'Reintentar';
	@override String get open => 'Abrir el mapa en pantalla completa';
	@override String get averagePrice => 'Precio medio';
	@override String get lastFillUp => 'Último repostaje';
}

// Path: settings.data.csvImport
class _TranslationsSettingsDataCsvImportEs implements TranslationsSettingsDataCsvImportFr {
	_TranslationsSettingsDataCsvImportEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String added({required Object added}) => 'Repostajes importados: ${added}';
	@override String addedAndSkipped({required Object added, required Object skipped}) => 'Repostajes importados: ${added}. Ya presentes, ignorados: ${skipped}.';
	@override String get nothingNew => 'Todos los repostajes de este archivo ya están en la app.';
	@override String get noFillUp => 'Este archivo no contiene ningún repostaje.';
	@override String get invalidFile => 'Este archivo no es una exportación de repostajes de Asek, o sus columnas han cambiado. No se ha importado nada.';
	@override String invalidLine({required Object line, required Object value}) => 'Línea ${line} ilegible: «${value}». No se ha importado nada.';
}

// Path: settings.privacy.sections.0
class _TranslationsSettingsPrivacy$sections$0i0$Es implements TranslationsSettingsPrivacy$sections$0i0$Fr {
	_TranslationsSettingsPrivacy$sections$0i0$Es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tus datos se quedan en tu teléfono';
	@override String get text => 'Tus repostajes (fecha, precio, volumen, distancia, kilometraje, lugar) y tus ajustes se guardan en tu teléfono. Asek no tiene cuentas, publicidad ni herramientas de análisis. La app no envía tus datos al desarrollador, que no tiene ningún servidor para recibirlos.';
}

// Path: settings.privacy.sections.1
class _TranslationsSettingsPrivacy$sections$0i1$Es implements TranslationsSettingsPrivacy$sections$0i1$Fr {
	_TranslationsSettingsPrivacy$sections$0i1$Es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tu ubicación';
	@override String get text => 'La ubicación es opcional: puedes escribir la dirección o dejar el lugar vacío. Si la permites, solo se lee mientras el formulario de un repostaje está abierto, para rellenar su lugar, nunca en segundo plano. Puedes retirar este permiso en los ajustes de Android.';
}

// Path: settings.privacy.sections.2
class _TranslationsSettingsPrivacy$sections$0i2$Es implements TranslationsSettingsPrivacy$sections$0i2$Fr {
	_TranslationsSettingsPrivacy$sections$0i2$Es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'La búsqueda de direcciones';
	@override String get text => 'Para encontrar una dirección a partir de una ubicación, o al revés, la app envía esa ubicación o dirección al servicio de direcciones de Android, normalmente proporcionado por Google, que la trata según su propia política de privacidad.';
}

// Path: settings.privacy.sections.3
class _TranslationsSettingsPrivacy$sections$0i3$Es implements TranslationsSettingsPrivacy$sections$0i3$Fr {
	_TranslationsSettingsPrivacy$sections$0i3$Es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'El mapa';
	@override String get text => 'El mapa de los repostajes se descarga de los servidores de OpenStreetMap. Como cualquier sitio web, reciben tu dirección IP, el nombre de la app y las zonas del mapa mostradas, pero no la lista de tus repostajes. Su política: https://osmfoundation.org/wiki/Privacy_Policy';
}

// Path: settings.privacy.sections.4
class _TranslationsSettingsPrivacy$sections$0i4$Es implements TranslationsSettingsPrivacy$sections$0i4$Fr {
	_TranslationsSettingsPrivacy$sections$0i4$Es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Exportaciones y copias de seguridad';
	@override String get text => 'Los archivos que exportas se guardan donde tú elijas. No están cifrados y contienen los lugares de tus repostajes: compártelos con cuidado. Si la copia de seguridad de Android está activada en tu teléfono, puede copiar los datos de la app en tu cuenta de Google.';
}

// Path: settings.privacy.sections.5
class _TranslationsSettingsPrivacy$sections$0i5$Es implements TranslationsSettingsPrivacy$sections$0i5$Fr {
	_TranslationsSettingsPrivacy$sections$0i5$Es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Conservación y eliminación';
	@override String get text => 'Tus datos se conservan hasta que los elimines: un repostaje desde el historial, o todo desde los ajustes, en la sección de datos. Desinstalar la app también los borra del teléfono. Los archivos exportados y las copias de seguridad de Android deben eliminarse por separado.';
}

// Path: settings.privacy.sections.6
class _TranslationsSettingsPrivacy$sections$0i6$Es implements TranslationsSettingsPrivacy$sections$0i6$Fr {
	_TranslationsSettingsPrivacy$sections$0i6$Es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Seguridad';
	@override String get text => 'Los datos se guardan en el espacio privado de la app, al que las demás apps no tienen acceso. El mapa se descarga mediante una conexión cifrada (HTTPS).';
}

// Path: settings.privacy.sections.7
class _TranslationsSettingsPrivacy$sections$0i7$Es implements TranslationsSettingsPrivacy$sections$0i7$Fr {
	_TranslationsSettingsPrivacy$sections$0i7$Es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Google Play';
	@override String get text => 'Si instalas la app desde Google Play, Google puede facilitar al desarrollador estadísticas e informes de fallos que no te identifican, según los ajustes de tu teléfono.';
}

// Path: settings.privacy.sections.8
class _TranslationsSettingsPrivacy$sections$0i8$Es implements TranslationsSettingsPrivacy$sections$0i8$Fr {
	_TranslationsSettingsPrivacy$sections$0i8$Es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Contacto y cambios';
	@override String get text => 'El desarrollador de Asek es Timothee-VIARD en GitHub. Para cualquier pregunta sobre tus datos: https://github.com/Timothee-VIARD/StatisFuel/issues\nEsa página es pública: no escribas en ella información personal. Si esta política cambia, la nueva versión y su fecha se mostrarán aquí.';
}

// Path: consumption.place.permission
class _TranslationsConsumptionPlacePermissionEs implements TranslationsConsumptionPlacePermissionFr {
	_TranslationsConsumptionPlacePermissionEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => '¿Usar tu ubicación?';
	@override String get text => 'Tu ubicación sirve para rellenar el lugar del repostaje y mostrarlo en el mapa. Solo se lee cuando añades o modificas un repostaje, y se guarda en tu teléfono. El servicio de direcciones de Android la recibe para encontrar la dirección.\n\nUna vez permitido el acceso, el lugar se rellenará solo en cada nuevo repostaje.';
	@override String get accept => 'Continuar';
	@override String get refuse => 'Ahora no';
}

// Path: statistics.chart.kind
class _TranslationsStatisticsChartKindEs implements TranslationsStatisticsChartKindFr {
	_TranslationsStatisticsChartKindEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get line => 'Línea';
	@override String get bar => 'Barras';
}

// Path: statistics.chart.styles
class _TranslationsStatisticsChartStylesEs implements TranslationsStatisticsChartStylesFr {
	_TranslationsStatisticsChartStylesEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get main => 'Principal';
	@override String get light => 'Discreto';
}

// Path: statistics.chart.metrics
class _TranslationsStatisticsChartMetricsEs implements TranslationsStatisticsChartMetricsFr {
	_TranslationsStatisticsChartMetricsEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get litersPer100km => 'Consumo';
	@override String get costPerKm => 'Coste por km';
	@override String get pricePerLiter => 'Precio por litro';
	@override String get totalPrice => 'Gasto';
	@override String get liters => 'Volumen';
	@override String get distance => 'Distancia';
	@override String get fillUps => 'Número de repostajes';
}

// Path: statistics.chart.aggregations
class _TranslationsStatisticsChartAggregationsEs implements TranslationsStatisticsChartAggregationsFr {
	_TranslationsStatisticsChartAggregationsEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get perFillUp => 'Por repostaje';
	@override String get monthlySum => 'Total mensual';
	@override String get monthlyAverage => 'Media mensual';
}

// Path: statistics.chart.seriesLabel
class _TranslationsStatisticsChartSeriesLabelEs implements TranslationsStatisticsChartSeriesLabelFr {
	_TranslationsStatisticsChartSeriesLabelEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String movingAverage({required Object metric, required Object count}) => '${metric} (media de ${count} repostajes)';
	@override String monthlySum({required Object metric}) => '${metric} (total/mes)';
	@override String monthlyAverage({required Object metric}) => '${metric} (media/mes)';
}

/// The flat map containing all translations for locale <es>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsEs {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'app_title' => 'Asek',
			'global.loading' => 'Cargando...',
			'global.forms.required' => 'Este campo es obligatorio',
			'global.forms.invalid' => 'Este campo no es válido',
			'global.forms.save' => 'Guardar',
			'global.forms.cancel' => 'Cancelar',
			'global.forms.success' => 'Guardado correctamente',
			'global.forms.error' => 'Se ha producido un error',
			'global.forms.notSpecified' => 'Sin especificar',
			'global.date.noDate' => 'Fecha desconocida',
			'global.date.formatReadable' => 'd \'de\' MMMM \'de\' yyyy',
			'global.date.monthFormat' => 'MMMM',
			'global.date.monthShortFormat' => 'MMM',
			'global.date.monthYearFormat' => 'MMMM \'de\' yyyy',
			'global.tiles.restoreDefaults' => 'Restaurar los bloques predeterminados',
			'global.tiles.deleteAll' => 'Eliminar todos los bloques',
			'global.confirm' => 'Confirmar',
			'global.delete' => 'Eliminar',
			'global.deleteAll' => 'Eliminar todo',
			'global.yes' => 'Sí',
			'global.no' => 'No',
			'global.csv.saveTitle' => 'Guardar el archivo CSV',
			'global.csv.exportCancelled' => 'Exportación cancelada',
			'global.csv.importCancelled' => 'Ningún archivo seleccionado',
			'global.loadError' => 'No se han podido leer tus repostajes.',
			'global.retry' => 'Reintentar',
			'settings.title' => 'Ajustes',
			'settings.appearance' => 'Apariencia',
			'settings.changeTheme' => 'Cambiar el tema',
			'settings.themes.system' => 'Sistema',
			'settings.themes.light' => 'Claro',
			'settings.themes.dark' => 'Oscuro',
			'settings.region' => 'Idioma y región',
			'settings.language' => 'Idioma',
			'settings.dateFormat' => 'Formato de fecha',
			'settings.currency' => 'Moneda',
			'settings.automatic' => 'Automático',
			'settings.automaticValue' => ({required Object value}) => 'Automático (${value})',
			'settings.languageHint' => 'Automático: idioma del teléfono.',
			'settings.dateFormatHint' => 'Automático: sigue el idioma.',
			'settings.currencyHint' => 'Automático: sigue la región del teléfono. Los importes ya introducidos no se convierten.',
			'settings.data.title' => 'Datos',
			'settings.data.exportProfile' => 'Exportar el perfil completo',
			'settings.data.exportProfileHint' => 'Repostajes, bloques y ajustes, para recuperarlo todo tras una reinstalación.',
			'settings.data.importProfile' => 'Importar un perfil',
			'settings.data.importProfileHint' => 'Sustituye todos los datos actuales.',
			'settings.data.exportFillUps' => 'Exportar los repostajes',
			'settings.data.exportFillUpsHint' => 'Archivo CSV, legible en una hoja de cálculo.',
			'settings.data.importFillUps' => 'Importar repostajes',
			'settings.data.importFillUpsHint' => 'Añade los repostajes de un archivo CSV a los de la app.',
			'settings.data.deleteFillUps' => 'Eliminar todos los repostajes',
			'settings.data.deleteFillUpsHint' => 'Conserva los bloques y los ajustes.',
			'settings.data.reset' => 'Restablecer la aplicación',
			'settings.data.resetHint' => 'Borra los repostajes, los bloques y los ajustes.',
			'settings.data.importConfirm' => ({required Object date, required Object count, required Object current}) => 'Perfil del ${date}, con ${count} repostajes. Sustituirá tus datos actuales: ${current} repostajes, bloques y ajustes.',
			'settings.data.replace' => 'Sustituir',
			'settings.data.resetConfirm' => '¿Borrar definitivamente todos tus repostajes, bloques y ajustes? Recuerda exportar antes tu perfil.',
			'settings.data.resetAction' => 'Restablecer',
			'settings.data.profileExported' => 'Perfil exportado',
			'settings.data.profileImported' => 'Perfil importado',
			'settings.data.resetDone' => 'Aplicación restablecida',
			'settings.data.invalidProfile' => 'Este archivo no es un perfil de Asek válido.',
			'settings.data.newerProfile' => 'Este perfil procede de una versión más reciente: actualiza la app.',
			'settings.data.csvImport.added' => ({required Object added}) => 'Repostajes importados: ${added}',
			'settings.data.csvImport.addedAndSkipped' => ({required Object added, required Object skipped}) => 'Repostajes importados: ${added}. Ya presentes, ignorados: ${skipped}.',
			'settings.data.csvImport.nothingNew' => 'Todos los repostajes de este archivo ya están en la app.',
			'settings.data.csvImport.noFillUp' => 'Este archivo no contiene ningún repostaje.',
			'settings.data.csvImport.invalidFile' => 'Este archivo no es una exportación de repostajes de Asek, o sus columnas han cambiado. No se ha importado nada.',
			'settings.data.csvImport.invalidLine' => ({required Object line, required Object value}) => 'Línea ${line} ilegible: «${value}». No se ha importado nada.',
			'settings.privacy.section' => 'Privacidad',
			'settings.privacy.title' => 'Política de privacidad',
			'settings.privacy.hint' => 'Qué hace la app con tus datos.',
			'settings.privacy.updated' => 'Última actualización: 24 de diciembre de 2026',
			'settings.privacy.sections.0.title' => 'Tus datos se quedan en tu teléfono',
			'settings.privacy.sections.0.text' => 'Tus repostajes (fecha, precio, volumen, distancia, kilometraje, lugar) y tus ajustes se guardan en tu teléfono. Asek no tiene cuentas, publicidad ni herramientas de análisis. La app no envía tus datos al desarrollador, que no tiene ningún servidor para recibirlos.',
			'settings.privacy.sections.1.title' => 'Tu ubicación',
			'settings.privacy.sections.1.text' => 'La ubicación es opcional: puedes escribir la dirección o dejar el lugar vacío. Si la permites, solo se lee mientras el formulario de un repostaje está abierto, para rellenar su lugar, nunca en segundo plano. Puedes retirar este permiso en los ajustes de Android.',
			'settings.privacy.sections.2.title' => 'La búsqueda de direcciones',
			'settings.privacy.sections.2.text' => 'Para encontrar una dirección a partir de una ubicación, o al revés, la app envía esa ubicación o dirección al servicio de direcciones de Android, normalmente proporcionado por Google, que la trata según su propia política de privacidad.',
			'settings.privacy.sections.3.title' => 'El mapa',
			'settings.privacy.sections.3.text' => 'El mapa de los repostajes se descarga de los servidores de OpenStreetMap. Como cualquier sitio web, reciben tu dirección IP, el nombre de la app y las zonas del mapa mostradas, pero no la lista de tus repostajes. Su política: https://osmfoundation.org/wiki/Privacy_Policy',
			'settings.privacy.sections.4.title' => 'Exportaciones y copias de seguridad',
			'settings.privacy.sections.4.text' => 'Los archivos que exportas se guardan donde tú elijas. No están cifrados y contienen los lugares de tus repostajes: compártelos con cuidado. Si la copia de seguridad de Android está activada en tu teléfono, puede copiar los datos de la app en tu cuenta de Google.',
			'settings.privacy.sections.5.title' => 'Conservación y eliminación',
			'settings.privacy.sections.5.text' => 'Tus datos se conservan hasta que los elimines: un repostaje desde el historial, o todo desde los ajustes, en la sección de datos. Desinstalar la app también los borra del teléfono. Los archivos exportados y las copias de seguridad de Android deben eliminarse por separado.',
			'settings.privacy.sections.6.title' => 'Seguridad',
			'settings.privacy.sections.6.text' => 'Los datos se guardan en el espacio privado de la app, al que las demás apps no tienen acceso. El mapa se descarga mediante una conexión cifrada (HTTPS).',
			'settings.privacy.sections.7.title' => 'Google Play',
			'settings.privacy.sections.7.text' => 'Si instalas la app desde Google Play, Google puede facilitar al desarrollador estadísticas e informes de fallos que no te identifican, según los ajustes de tu teléfono.',
			'settings.privacy.sections.8.title' => 'Contacto y cambios',
			'settings.privacy.sections.8.text' => 'El desarrollador de Asek es Timothee-VIARD en GitHub. Para cualquier pregunta sobre tus datos: https://github.com/Timothee-VIARD/StatisFuel/issues\nEsa página es pública: no escribas en ella información personal. Si esta política cambia, la nueva versión y su fecha se mostrarán aquí.',
			'unit.distance' => 'km',
			'unit.volume' => 'L',
			'unit.litersPer100km' => 'L/100km',
			'unit.fillUps' => 'repostajes',
			'consumption.warningDeleteAll' => '¿Seguro que quieres eliminar todos los repostajes?',
			'consumption.noData' => 'Tus repostajes aparecerán aquí.',
			'consumption.totalPrice' => 'Precio total',
			'consumption.volume' => 'Volumen',
			'consumption.liters' => 'Litros',
			'consumption.distance' => 'Distancia',
			'consumption.mileage' => 'Kilometraje',
			'consumption.pricePerLiter' => 'Precio/Litro',
			'consumption.modify' => 'Modificar',
			'consumption.place.label' => 'Lugar',
			'consumption.place.utiliserMaPositionActuelle' => 'Usar mi ubicación actual',
			'consumption.place.hint' => 'Dirección o ciudad',
			'consumption.place.unavailable' => 'Ubicación no disponible, puedes escribir la dirección.',
			'consumption.place.notFound' => 'Dirección no encontrada: se guardará tal cual.',
			'consumption.place.permission.title' => '¿Usar tu ubicación?',
			'consumption.place.permission.text' => 'Tu ubicación sirve para rellenar el lugar del repostaje y mostrarlo en el mapa. Solo se lee cuando añades o modificas un repostaje, y se guarda en tu teléfono. El servicio de direcciones de Android la recibe para encontrar la dirección.\n\nUna vez permitido el acceso, el lugar se rellenará solo en cada nuevo repostaje.',
			'consumption.place.permission.accept' => 'Continuar',
			'consumption.place.permission.refuse' => 'Ahora no',
			'consumption.date' => 'Fecha',
			'consumption.newConsumption' => 'Nuevo repostaje',
			'consumption.form.newTitle' => 'Nuevo repostaje',
			'consumption.form.editTitle' => 'Modificar el repostaje',
			'consumption.form.close' => 'Cerrar',
			'consumption.form.fuel' => 'Combustible',
			'consumption.form.trip' => 'Trayecto',
			'consumption.form.computed' => 'Calculado',
			'consumption.form.partialHint' => 'El depósito no se llenó del todo',
			'consumption.form.partialPending' => 'El consumo se calculará cuando vuelvas a llenar el depósito.',
			'consumption.form.partialIncluded' => 'Incluye los repostajes parciales anteriores',
			'consumption.form.previousMileage' => ({required Object value}) => 'Lectura anterior: ${value}',
			'consumption.form.deleteConfirm' => ({required Object date}) => '¿Eliminar el repostaje del ${date}?',
			'consumption.form.discardConfirm' => '¿Cerrar sin guardar los cambios?',
			'consumption.form.discard' => 'No guardar',
			'consumption.form.saveError' => 'No se ha podido guardar el repostaje. Tus datos siguen aquí: inténtalo de nuevo.',
			'consumption.incomplete' => 'Repostaje incompleto',
			'consumption.partial' => 'Repostaje parcial',
			'dashboard.title' => 'Panel',
			'dashboard.averageConsumption' => 'Consumo medio',
			'dashboard.averageCostPerKm' => 'Coste medio por km',
			'dashboard.addConsumption' => 'Añadir un repostaje',
			'dashboard.lastConsumptionInfo' => 'Datos del último repostaje',
			'dashboard.averageDistanceBetweenFillUps' => 'Distancia media entre repostajes',
			'dashboard.estimatedDistanceBeforeNextFillUp' => 'Distancia estimada hasta el próximo repostaje',
			'dashboard.distanceDriven' => 'Distancia recorrida',
			'dashboard.expense' => 'Gasto',
			'dashboard.fillUps' => 'Número de repostajes',
			'dashboard.date' => 'Fecha',
			'dashboard.literPrice' => 'Precio por litro',
			'dashboard.volume' => 'Volumen',
			'dashboard.cost' => 'Coste',
			'dashboard.distance' => 'Distancia',
			'dashboard.consumption' => 'Consumo',
			'dashboard.quickAction' => 'Acción rápida',
			'dashboard.info' => 'Información',
			'dashboard.comparedToAverage' => ({required Object period}) => 'respecto a la media ${period}',
			'dashboard.edit.title' => 'Modificar el panel',
			'dashboard.edit.period' => 'Período de las métricas',
			'dashboard.edit.done' => 'Listo',
			'dashboard.edit.deleteAllConfirm' => '¿Eliminar todos los bloques del panel? Podrás volver a añadirlos o restaurar los predeterminados.',
			'dashboard.edit.cards' => 'Tarjetas mostradas',
			'dashboard.edit.cardsHint' => 'Arrastra una tarjeta para moverla.',
			'dashboard.edit.available' => 'Tarjetas para añadir',
			'dashboard.edit.allAdded' => 'Se muestran todas las tarjetas.',
			'dashboard.edit.empty' => 'Ninguna tarjeta mostrada',
			'dashboard.edit.add' => 'Añadir la tarjeta',
			'dashboard.edit.remove' => 'Quitar la tarjeta',
			'dashboard.edit.expand' => 'Ampliar a dos columnas',
			'dashboard.edit.shrink' => 'Reducir a una columna',
			'dashboard.welcome.title' => '¡Te damos la bienvenida!',
			'dashboard.welcome.text' => 'Anota cada repostaje, la app calcula el resto.',
			'dashboard.welcome.consumption' => 'Tu consumo, repostaje tras repostaje',
			'dashboard.welcome.costs' => 'Lo que te cuesta de verdad cada kilómetro',
			'dashboard.welcome.privacy' => 'Tus repostajes se quedan en tu teléfono, sin cuenta',
			'dashboard.welcome.addFirst' => 'Añadir mi primer repostaje',
			'dashboard.welcome.importProfile' => 'Ya tengo un perfil exportado',
			'history.title' => 'Historial',
			'history.messages.updated' => 'Repostaje actualizado',
			'history.messages.deleted' => 'Repostaje eliminado',
			'history.messages.deletedAll' => 'Todos los repostajes eliminados',
			'history.messages.exported' => 'Exportación CSV completada',
			'history.messages.deleteError' => 'No se ha podido eliminar el repostaje.',
			'history.filters.title' => 'Filtrar',
			'history.filters.allDates' => 'Todas las fechas',
			'history.filters.station' => 'Gasolinera',
			'history.filters.showAllStations' => ({required Object count}) => 'Mostrar las ${count} gasolineras',
			'history.filters.reset' => 'Restablecer',
			'history.filters.apply' => ({required Object count}) => 'Ver resultados (${count})',
			'history.filters.results' => ({required Object count, required Object total}) => 'Resultados: ${count} de ${total}',
			'history.filters.noResults' => 'Ningún repostaje coincide con los filtros',
			'history.calendar.show' => 'Vista de calendario',
			'history.calendar.showList' => 'Vista de lista',
			'history.calendar.empty' => 'Ningún repostaje este mes',
			'period.threeMonths' => '3 meses',
			'period.sixMonths' => '6 meses',
			'period.oneYear' => '1 año',
			'period.all' => 'Todo',
			'period.range.threeMonths' => 'en 3 meses',
			'period.range.sixMonths' => 'en 6 meses',
			'period.range.oneYear' => 'en 1 año',
			'period.range.all' => 'desde el principio',
			'statistics.title' => 'Estadísticas',
			'statistics.average' => 'Media',
			'statistics.noDataForPeriod' => 'No hay datos en este período',
			'statistics.consumptionChart.title' => 'Consumo (L/100km)',
			'statistics.consumptionChart.fillUp' => 'Repostaje',
			'statistics.consumptionChart.movingAverage' => ({required Object count}) => 'Media de ${count} repostajes',
			'statistics.expensesChart.title' => 'Gastos mensuales',
			'statistics.pricePerLiterChart.title' => 'Precio por litro',
			'statistics.costPerKmChart.title' => 'Coste por km',
			'statistics.edit.title' => 'Modificar las estadísticas',
			'statistics.edit.hint' => 'Arrastra un bloque para moverlo.',
			'statistics.edit.deleteAllConfirm' => '¿Eliminar todos los bloques de la página, incluidos tus gráficos? Podrás restaurar los bloques predeterminados.',
			'statistics.edit.done' => 'Listo',
			'statistics.monthlyComparison.title' => 'Comparación mensual',
			'statistics.monthlyComparison.subtitle' => 'Gasto del último mes completo, comparado con el año anterior',
			'statistics.monthlyComparison.notEnoughData' => 'Aún no hay comparación: ningún gasto en uno de los dos meses',
			'statistics.bestWorstFillUp.title' => 'Mejor y peor repostaje',
			'statistics.bestWorstFillUp.best' => 'Mejor',
			'statistics.bestWorstFillUp.worst' => 'Peor',
			'statistics.bestWorstFillUp.notEnoughData' => 'Se necesitan al menos dos repostajes en este período',
			'statistics.chart.add' => 'Añadir un gráfico',
			'statistics.chart.newTitle' => 'Nuevo gráfico',
			'statistics.chart.editTitle' => 'Modificar el gráfico',
			'statistics.chart.preview' => 'Vista previa',
			'statistics.chart.title' => 'Título',
			'statistics.chart.titleHint' => 'Ej.: Precio por litro',
			'statistics.chart.type' => 'Tipo',
			'statistics.chart.kind.line' => 'Línea',
			'statistics.chart.kind.bar' => 'Barras',
			'statistics.chart.data' => 'Datos',
			'statistics.chart.addSeries' => 'Añadir un dato',
			'statistics.chart.removeSeries' => 'Quitar este dato',
			'statistics.chart.metric' => 'Dato',
			'statistics.chart.aggregation' => 'Agrupación',
			'statistics.chart.movingAverage' => 'Media móvil',
			'statistics.chart.movingAverageNone' => 'Ninguna',
			'statistics.chart.movingAverageCount' => ({required Object count}) => 'De ${count} repostajes',
			'statistics.chart.style' => 'Estilo',
			'statistics.chart.styles.main' => 'Principal',
			'statistics.chart.styles.light' => 'Discreto',
			'statistics.chart.color' => 'Color',
			'statistics.chart.options' => 'Opciones',
			'statistics.chart.averageLine' => 'Línea de media',
			'statistics.chart.yFromZero' => 'Eje vertical desde 0',
			'statistics.chart.trend' => 'Línea de tendencia',
			'statistics.chart.separateScale' => 'Escala separada (eje derecho)',
			'statistics.chart.separateScaleForced' => 'Unidad distinta a la del primer dato',
			'statistics.chart.leftAxisName' => 'Nombre del eje izquierdo',
			'statistics.chart.rightAxisName' => 'Nombre del eje derecho',
			'statistics.chart.axisNameHelper' => 'Opcional: nombre automático si está vacío',
			'statistics.chart.trendLegend' => ({required Object value}) => 'Tendencia: ${value} / mes',
			'statistics.chart.save' => 'Guardar',
			'statistics.chart.edit' => 'Modificar',
			'statistics.chart.deleteConfirm' => ({required Object title}) => '¿Eliminar el gráfico «${title}»?',
			'statistics.chart.noCharts' => 'Ningún bloque',
			'statistics.chart.metrics.litersPer100km' => 'Consumo',
			'statistics.chart.metrics.costPerKm' => 'Coste por km',
			'statistics.chart.metrics.pricePerLiter' => 'Precio por litro',
			'statistics.chart.metrics.totalPrice' => 'Gasto',
			'statistics.chart.metrics.liters' => 'Volumen',
			'statistics.chart.metrics.distance' => 'Distancia',
			'statistics.chart.metrics.fillUps' => 'Número de repostajes',
			'statistics.chart.aggregations.perFillUp' => 'Por repostaje',
			'statistics.chart.aggregations.monthlySum' => 'Total mensual',
			'statistics.chart.aggregations.monthlyAverage' => 'Media mensual',
			'statistics.chart.seriesLabel.movingAverage' => ({required Object metric, required Object count}) => '${metric} (media de ${count} repostajes)',
			'statistics.chart.seriesLabel.monthlySum' => ({required Object metric}) => '${metric} (total/mes)',
			'statistics.chart.seriesLabel.monthlyAverage' => ({required Object metric}) => '${metric} (media/mes)',
			'statistics.stationsRanking.title' => 'Gasolineras más baratas',
			'statistics.stationsRanking.notEnoughData' => 'Se necesitan al menos dos gasolineras localizadas con un precio en este período',
			'statistics.stationsRanking.showAll' => ({required Object count}) => 'Mostrar todo (${count})',
			'statistics.stationsRanking.showLess' => 'Mostrar menos',
			'statistics.stationsRanking.fillUps' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(n, one: '${n} repostaje', other: '${n} repostajes', ), 
			'statistics.stationsMap.title' => 'Mapa de los repostajes',
			'statistics.stationsMap.empty' => 'Ningún repostaje con ubicación en este período',
			'statistics.stationsMap.offline' => 'No se puede cargar el mapa sin conexión',
			'statistics.stationsMap.partiallyOffline' => 'Sin conexión: mapa incompleto',
			'statistics.stationsMap.unavailable' => 'El mapa no está disponible en este momento',
			'statistics.stationsMap.retry' => 'Reintentar',
			'statistics.stationsMap.open' => 'Abrir el mapa en pantalla completa',
			'statistics.stationsMap.averagePrice' => 'Precio medio',
			'statistics.stationsMap.lastFillUp' => 'Último repostaje',
			'statistics.noFillUp' => 'Tus estadísticas aparecerán aquí después del primer repostaje.',
			_ => null,
		};
	}
}
