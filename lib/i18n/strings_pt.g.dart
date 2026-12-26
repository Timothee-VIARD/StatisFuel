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
class TranslationsPt with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsPt({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.pt,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <pt>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	late final TranslationsPt _root = this; // ignore: unused_field

	@override 
	TranslationsPt $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsPt(meta: meta ?? this.$meta);

	// Translations
	@override String get app_title => 'Asek';
	@override late final _TranslationsGlobalPt global = _TranslationsGlobalPt._(_root);
	@override late final _TranslationsSettingsPt settings = _TranslationsSettingsPt._(_root);
	@override late final _TranslationsUnitPt unit = _TranslationsUnitPt._(_root);
	@override late final _TranslationsConsumptionPt consumption = _TranslationsConsumptionPt._(_root);
	@override late final _TranslationsDashboardPt dashboard = _TranslationsDashboardPt._(_root);
	@override late final _TranslationsHistoryPt history = _TranslationsHistoryPt._(_root);
	@override late final _TranslationsPeriodPt period = _TranslationsPeriodPt._(_root);
	@override late final _TranslationsStatisticsPt statistics = _TranslationsStatisticsPt._(_root);
}

// Path: global
class _TranslationsGlobalPt implements TranslationsGlobalFr {
	_TranslationsGlobalPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get loading => 'A carregar...';
	@override late final _TranslationsGlobalFormsPt forms = _TranslationsGlobalFormsPt._(_root);
	@override late final _TranslationsGlobalDatePt date = _TranslationsGlobalDatePt._(_root);
	@override late final _TranslationsGlobalTilesPt tiles = _TranslationsGlobalTilesPt._(_root);
	@override String get confirm => 'Confirmar';
	@override String get delete => 'Eliminar';
	@override String get deleteAll => 'Eliminar tudo';
	@override String get yes => 'Sim';
	@override String get no => 'Não';
	@override late final _TranslationsGlobalCsvPt csv = _TranslationsGlobalCsvPt._(_root);
	@override String get loadError => 'Não foi possível ler os seus abastecimentos.';
	@override String get retry => 'Tentar novamente';
}

// Path: settings
class _TranslationsSettingsPt implements TranslationsSettingsFr {
	_TranslationsSettingsPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Definições';
	@override String get appearance => 'Aspeto';
	@override String get changeTheme => 'Alterar o tema';
	@override late final _TranslationsSettingsThemesPt themes = _TranslationsSettingsThemesPt._(_root);
	@override String get region => 'Idioma e região';
	@override String get language => 'Idioma';
	@override String get dateFormat => 'Formato da data';
	@override String get currency => 'Moeda';
	@override String get automatic => 'Automático';
	@override String automaticValue({required Object value}) => 'Automático (${value})';
	@override String get languageHint => 'Automático: idioma do telemóvel.';
	@override String get dateFormatHint => 'Automático: segue o idioma.';
	@override String get currencyHint => 'Automático: segue a região do telemóvel. Os montantes já introduzidos não são convertidos.';
	@override late final _TranslationsSettingsDataPt data = _TranslationsSettingsDataPt._(_root);
	@override late final _TranslationsSettingsPrivacyPt privacy = _TranslationsSettingsPrivacyPt._(_root);
}

// Path: unit
class _TranslationsUnitPt implements TranslationsUnitFr {
	_TranslationsUnitPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get distance => 'km';
	@override String get volume => 'L';
	@override String get litersPer100km => 'L/100km';
	@override String get fillUps => 'abastecimentos';
}

// Path: consumption
class _TranslationsConsumptionPt implements TranslationsConsumptionFr {
	_TranslationsConsumptionPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get warningDeleteAll => 'Tem a certeza de que quer eliminar todos os abastecimentos?';
	@override String get noData => 'Os seus abastecimentos aparecerão aqui.';
	@override String get totalPrice => 'Preço total';
	@override String get volume => 'Volume';
	@override String get liters => 'Litros';
	@override String get distance => 'Distância';
	@override String get mileage => 'Quilometragem';
	@override String get pricePerLiter => 'Preço/Litro';
	@override String get modify => 'Modificar';
	@override late final _TranslationsConsumptionPlacePt place = _TranslationsConsumptionPlacePt._(_root);
	@override String get date => 'Data';
	@override String get newConsumption => 'Novo abastecimento';
	@override late final _TranslationsConsumptionFormPt form = _TranslationsConsumptionFormPt._(_root);
	@override String get incomplete => 'Abastecimento incompleto';
	@override String get partial => 'Abastecimento parcial';
}

// Path: dashboard
class _TranslationsDashboardPt implements TranslationsDashboardFr {
	_TranslationsDashboardPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Painel';
	@override String get averageConsumption => 'Consumo médio';
	@override String get averageCostPerKm => 'Custo médio por km';
	@override String get addConsumption => 'Adicionar um abastecimento';
	@override String get lastConsumptionInfo => 'Dados do último abastecimento';
	@override String get averageDistanceBetweenFillUps => 'Distância média entre abastecimentos';
	@override String get estimatedDistanceBeforeNextFillUp => 'Distância estimada até ao próximo abastecimento';
	@override String get distanceDriven => 'Distância percorrida';
	@override String get expense => 'Despesa';
	@override String get fillUps => 'Número de abastecimentos';
	@override String get date => 'Data';
	@override String get literPrice => 'Preço por litro';
	@override String get volume => 'Volume';
	@override String get cost => 'Custo';
	@override String get distance => 'Distância';
	@override String get consumption => 'Consumo';
	@override String get quickAction => 'Ação rápida';
	@override String get info => 'Informação';
	@override String comparedToAverage({required Object period}) => 'em relação à média ${period}';
	@override late final _TranslationsDashboardEditPt edit = _TranslationsDashboardEditPt._(_root);
	@override late final _TranslationsDashboardWelcomePt welcome = _TranslationsDashboardWelcomePt._(_root);
}

// Path: history
class _TranslationsHistoryPt implements TranslationsHistoryFr {
	_TranslationsHistoryPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Histórico';
	@override late final _TranslationsHistoryMessagesPt messages = _TranslationsHistoryMessagesPt._(_root);
	@override late final _TranslationsHistoryFiltersPt filters = _TranslationsHistoryFiltersPt._(_root);
	@override late final _TranslationsHistoryCalendarPt calendar = _TranslationsHistoryCalendarPt._(_root);
}

// Path: period
class _TranslationsPeriodPt implements TranslationsPeriodFr {
	_TranslationsPeriodPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get threeMonths => '3 meses';
	@override String get sixMonths => '6 meses';
	@override String get oneYear => '1 ano';
	@override String get all => 'Tudo';
	@override late final _TranslationsPeriodRangePt range = _TranslationsPeriodRangePt._(_root);
}

// Path: statistics
class _TranslationsStatisticsPt implements TranslationsStatisticsFr {
	_TranslationsStatisticsPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Estatísticas';
	@override String get average => 'Média';
	@override String get noDataForPeriod => 'Sem dados neste período';
	@override late final _TranslationsStatisticsConsumptionChartPt consumptionChart = _TranslationsStatisticsConsumptionChartPt._(_root);
	@override late final _TranslationsStatisticsExpensesChartPt expensesChart = _TranslationsStatisticsExpensesChartPt._(_root);
	@override late final _TranslationsStatisticsPricePerLiterChartPt pricePerLiterChart = _TranslationsStatisticsPricePerLiterChartPt._(_root);
	@override late final _TranslationsStatisticsCostPerKmChartPt costPerKmChart = _TranslationsStatisticsCostPerKmChartPt._(_root);
	@override late final _TranslationsStatisticsEditPt edit = _TranslationsStatisticsEditPt._(_root);
	@override late final _TranslationsStatisticsMonthlyComparisonPt monthlyComparison = _TranslationsStatisticsMonthlyComparisonPt._(_root);
	@override late final _TranslationsStatisticsBestWorstFillUpPt bestWorstFillUp = _TranslationsStatisticsBestWorstFillUpPt._(_root);
	@override late final _TranslationsStatisticsChartPt chart = _TranslationsStatisticsChartPt._(_root);
	@override late final _TranslationsStatisticsStationsRankingPt stationsRanking = _TranslationsStatisticsStationsRankingPt._(_root);
	@override late final _TranslationsStatisticsStationsMapPt stationsMap = _TranslationsStatisticsStationsMapPt._(_root);
	@override String get noFillUp => 'As suas estatísticas aparecerão aqui após o primeiro abastecimento.';
}

// Path: global.forms
class _TranslationsGlobalFormsPt implements TranslationsGlobalFormsFr {
	_TranslationsGlobalFormsPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get required => 'Este campo é obrigatório';
	@override String get invalid => 'Este campo é inválido';
	@override String get save => 'Guardar';
	@override String get cancel => 'Cancelar';
	@override String get success => 'Guardado com sucesso';
	@override String get error => 'Ocorreu um erro';
	@override String get notSpecified => 'Não especificado';
}

// Path: global.date
class _TranslationsGlobalDatePt implements TranslationsGlobalDateFr {
	_TranslationsGlobalDatePt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get noDate => 'Data desconhecida';
	@override String get formatReadable => 'd \'de\' MMMM \'de\' yyyy';
	@override String get monthFormat => 'MMMM';
	@override String get monthShortFormat => 'MMM';
	@override String get monthYearFormat => 'MMMM \'de\' yyyy';
}

// Path: global.tiles
class _TranslationsGlobalTilesPt implements TranslationsGlobalTilesFr {
	_TranslationsGlobalTilesPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get restoreDefaults => 'Restaurar os blocos predefinidos';
	@override String get deleteAll => 'Eliminar todos os blocos';
}

// Path: global.csv
class _TranslationsGlobalCsvPt implements TranslationsGlobalCsvFr {
	_TranslationsGlobalCsvPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get saveTitle => 'Guardar o ficheiro CSV';
	@override String get exportCancelled => 'Exportação cancelada';
	@override String get importCancelled => 'Nenhum ficheiro selecionado';
}

// Path: settings.themes
class _TranslationsSettingsThemesPt implements TranslationsSettingsThemesFr {
	_TranslationsSettingsThemesPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get system => 'Sistema';
	@override String get light => 'Claro';
	@override String get dark => 'Escuro';
}

// Path: settings.data
class _TranslationsSettingsDataPt implements TranslationsSettingsDataFr {
	_TranslationsSettingsDataPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Dados';
	@override String get exportProfile => 'Exportar o perfil completo';
	@override String get exportProfileHint => 'Abastecimentos, blocos e definições, para recuperar tudo após uma reinstalação.';
	@override String get importProfile => 'Importar um perfil';
	@override String get importProfileHint => 'Substitui todos os dados atuais.';
	@override String get exportFillUps => 'Exportar os abastecimentos';
	@override String get exportFillUpsHint => 'Ficheiro CSV, legível numa folha de cálculo.';
	@override String get importFillUps => 'Importar abastecimentos';
	@override String get importFillUpsHint => 'Adiciona os abastecimentos de um ficheiro CSV aos da app.';
	@override String get deleteFillUps => 'Eliminar todos os abastecimentos';
	@override String get deleteFillUpsHint => 'Mantém os blocos e as definições.';
	@override String get reset => 'Repor a aplicação';
	@override String get resetHint => 'Apaga os abastecimentos, os blocos e as definições.';
	@override String importConfirm({required Object date, required Object count, required Object current}) => 'Perfil de ${date}, com ${count} abastecimentos. Substituirá os seus dados atuais: ${current} abastecimentos, blocos e definições.';
	@override String get replace => 'Substituir';
	@override String get resetConfirm => 'Apagar definitivamente todos os seus abastecimentos, blocos e definições? Lembre-se de exportar antes o seu perfil.';
	@override String get resetAction => 'Repor';
	@override String get profileExported => 'Perfil exportado';
	@override String get profileImported => 'Perfil importado';
	@override String get resetDone => 'Aplicação reposta';
	@override String get invalidProfile => 'Este ficheiro não é um perfil Asek válido.';
	@override String get newerProfile => 'Este perfil vem de uma versão mais recente: atualize a app.';
	@override late final _TranslationsSettingsDataCsvImportPt csvImport = _TranslationsSettingsDataCsvImportPt._(_root);
}

// Path: settings.privacy
class _TranslationsSettingsPrivacyPt implements TranslationsSettingsPrivacyFr {
	_TranslationsSettingsPrivacyPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get section => 'Privacidade';
	@override String get title => 'Política de privacidade';
	@override String get hint => 'O que a app faz com os seus dados.';
	@override String get updated => 'Última atualização: 24 de dezembro de 2026';
	@override List<dynamic> get sections => [
		_TranslationsSettingsPrivacy$sections$0i0$Pt._(_root),
		_TranslationsSettingsPrivacy$sections$0i1$Pt._(_root),
		_TranslationsSettingsPrivacy$sections$0i2$Pt._(_root),
		_TranslationsSettingsPrivacy$sections$0i3$Pt._(_root),
		_TranslationsSettingsPrivacy$sections$0i4$Pt._(_root),
		_TranslationsSettingsPrivacy$sections$0i5$Pt._(_root),
		_TranslationsSettingsPrivacy$sections$0i6$Pt._(_root),
		_TranslationsSettingsPrivacy$sections$0i7$Pt._(_root),
		_TranslationsSettingsPrivacy$sections$0i8$Pt._(_root),
	];
}

// Path: consumption.place
class _TranslationsConsumptionPlacePt implements TranslationsConsumptionPlaceFr {
	_TranslationsConsumptionPlacePt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get label => 'Local';
	@override String get utiliserMaPositionActuelle => 'Usar a minha localização atual';
	@override String get hint => 'Morada ou cidade';
	@override String get unavailable => 'Localização indisponível, pode escrever a morada.';
	@override String get notFound => 'Morada não encontrada: será guardada tal como está.';
	@override late final _TranslationsConsumptionPlacePermissionPt permission = _TranslationsConsumptionPlacePermissionPt._(_root);
}

// Path: consumption.form
class _TranslationsConsumptionFormPt implements TranslationsConsumptionFormFr {
	_TranslationsConsumptionFormPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get newTitle => 'Novo abastecimento';
	@override String get editTitle => 'Modificar o abastecimento';
	@override String get close => 'Fechar';
	@override String get fuel => 'Combustível';
	@override String get trip => 'Trajeto';
	@override String get computed => 'Calculado';
	@override String get partialHint => 'O depósito não ficou cheio';
	@override String get partialPending => 'O consumo será calculado no próximo depósito cheio.';
	@override String get partialIncluded => 'Inclui os abastecimentos parciais anteriores';
	@override String previousMileage({required Object value}) => 'Leitura anterior: ${value}';
	@override String deleteConfirm({required Object date}) => 'Eliminar o abastecimento de ${date}?';
	@override String get discardConfirm => 'Fechar sem guardar as alterações?';
	@override String get discard => 'Não guardar';
	@override String get saveError => 'Não foi possível guardar o abastecimento. Os seus dados continuam aqui: tente novamente.';
}

// Path: dashboard.edit
class _TranslationsDashboardEditPt implements TranslationsDashboardEditFr {
	_TranslationsDashboardEditPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Modificar o painel';
	@override String get period => 'Período das métricas';
	@override String get done => 'Concluir';
	@override String get deleteAllConfirm => 'Eliminar todos os blocos do painel? Poderá voltar a adicioná-los ou restaurar os predefinidos.';
	@override String get cards => 'Cartões apresentados';
	@override String get cardsHint => 'Arraste um cartão para o mover.';
	@override String get available => 'Cartões para adicionar';
	@override String get allAdded => 'Todos os cartões são apresentados.';
	@override String get empty => 'Nenhum cartão apresentado';
	@override String get add => 'Adicionar o cartão';
	@override String get remove => 'Remover o cartão';
	@override String get expand => 'Expandir para duas colunas';
	@override String get shrink => 'Reduzir para uma coluna';
}

// Path: dashboard.welcome
class _TranslationsDashboardWelcomePt implements TranslationsDashboardWelcomeFr {
	_TranslationsDashboardWelcomePt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Boas-vindas!';
	@override String get text => 'Registe cada abastecimento, a app calcula o resto.';
	@override String get consumption => 'O seu consumo, abastecimento após abastecimento';
	@override String get costs => 'Quanto lhe custa realmente cada quilómetro';
	@override String get privacy => 'Os seus abastecimentos ficam no seu telemóvel, sem conta';
	@override String get addFirst => 'Adicionar o meu primeiro abastecimento';
	@override String get importProfile => 'Já tenho um perfil exportado';
}

// Path: history.messages
class _TranslationsHistoryMessagesPt implements TranslationsHistoryMessagesFr {
	_TranslationsHistoryMessagesPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get updated => 'Abastecimento atualizado';
	@override String get deleted => 'Abastecimento eliminado';
	@override String get deletedAll => 'Todos os abastecimentos eliminados';
	@override String get exported => 'Exportação CSV concluída';
	@override String get deleteError => 'Não foi possível eliminar o abastecimento.';
}

// Path: history.filters
class _TranslationsHistoryFiltersPt implements TranslationsHistoryFiltersFr {
	_TranslationsHistoryFiltersPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Filtrar';
	@override String get allDates => 'Todas as datas';
	@override String get station => 'Posto';
	@override String showAllStations({required Object count}) => 'Mostrar os ${count} postos';
	@override String get reset => 'Repor';
	@override String apply({required Object count}) => 'Ver resultados (${count})';
	@override String results({required Object count, required Object total}) => 'Resultados: ${count} de ${total}';
	@override String get noResults => 'Nenhum abastecimento corresponde aos filtros';
}

// Path: history.calendar
class _TranslationsHistoryCalendarPt implements TranslationsHistoryCalendarFr {
	_TranslationsHistoryCalendarPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get show => 'Vista de calendário';
	@override String get showList => 'Vista de lista';
	@override String get empty => 'Nenhum abastecimento neste mês';
}

// Path: period.range
class _TranslationsPeriodRangePt implements TranslationsPeriodRangeFr {
	_TranslationsPeriodRangePt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get threeMonths => 'em 3 meses';
	@override String get sixMonths => 'em 6 meses';
	@override String get oneYear => 'em 1 ano';
	@override String get all => 'desde o início';
}

// Path: statistics.consumptionChart
class _TranslationsStatisticsConsumptionChartPt implements TranslationsStatisticsConsumptionChartFr {
	_TranslationsStatisticsConsumptionChartPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Consumo (L/100km)';
	@override String get fillUp => 'Abastecimento';
	@override String movingAverage({required Object count}) => 'Média de ${count} abastecimentos';
}

// Path: statistics.expensesChart
class _TranslationsStatisticsExpensesChartPt implements TranslationsStatisticsExpensesChartFr {
	_TranslationsStatisticsExpensesChartPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Despesas mensais';
}

// Path: statistics.pricePerLiterChart
class _TranslationsStatisticsPricePerLiterChartPt implements TranslationsStatisticsPricePerLiterChartFr {
	_TranslationsStatisticsPricePerLiterChartPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Preço por litro';
}

// Path: statistics.costPerKmChart
class _TranslationsStatisticsCostPerKmChartPt implements TranslationsStatisticsCostPerKmChartFr {
	_TranslationsStatisticsCostPerKmChartPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Custo por km';
}

// Path: statistics.edit
class _TranslationsStatisticsEditPt implements TranslationsStatisticsEditFr {
	_TranslationsStatisticsEditPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Modificar as estatísticas';
	@override String get hint => 'Arraste um bloco para o mover.';
	@override String get deleteAllConfirm => 'Eliminar todos os blocos da página, incluindo os seus gráficos? Poderá restaurar os blocos predefinidos.';
	@override String get done => 'Concluir';
}

// Path: statistics.monthlyComparison
class _TranslationsStatisticsMonthlyComparisonPt implements TranslationsStatisticsMonthlyComparisonFr {
	_TranslationsStatisticsMonthlyComparisonPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Comparação mensal';
	@override String get subtitle => 'Despesa do último mês completo, em comparação com o ano anterior';
	@override String get notEnoughData => 'Ainda sem comparação: nenhuma despesa num dos dois meses';
}

// Path: statistics.bestWorstFillUp
class _TranslationsStatisticsBestWorstFillUpPt implements TranslationsStatisticsBestWorstFillUpFr {
	_TranslationsStatisticsBestWorstFillUpPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Melhor e pior abastecimento';
	@override String get best => 'Melhor';
	@override String get worst => 'Pior';
	@override String get notEnoughData => 'São necessários pelo menos dois abastecimentos neste período';
}

// Path: statistics.chart
class _TranslationsStatisticsChartPt implements TranslationsStatisticsChartFr {
	_TranslationsStatisticsChartPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get add => 'Adicionar um gráfico';
	@override String get newTitle => 'Novo gráfico';
	@override String get editTitle => 'Modificar o gráfico';
	@override String get preview => 'Pré-visualização';
	@override String get title => 'Título';
	@override String get titleHint => 'Ex.: Preço por litro';
	@override String get type => 'Tipo';
	@override late final _TranslationsStatisticsChartKindPt kind = _TranslationsStatisticsChartKindPt._(_root);
	@override String get data => 'Dados';
	@override String get addSeries => 'Adicionar dados';
	@override String get removeSeries => 'Remover estes dados';
	@override String get metric => 'Dado';
	@override String get aggregation => 'Agrupamento';
	@override String get movingAverage => 'Média móvel';
	@override String get movingAverageNone => 'Nenhuma';
	@override String movingAverageCount({required Object count}) => 'De ${count} abastecimentos';
	@override String get style => 'Estilo';
	@override late final _TranslationsStatisticsChartStylesPt styles = _TranslationsStatisticsChartStylesPt._(_root);
	@override String get color => 'Cor';
	@override String get options => 'Opções';
	@override String get averageLine => 'Linha da média';
	@override String get yFromZero => 'Eixo vertical a partir de 0';
	@override String get trend => 'Linha de tendência';
	@override String get separateScale => 'Escala separada (eixo direito)';
	@override String get separateScaleForced => 'Unidade diferente da dos primeiros dados';
	@override String get leftAxisName => 'Nome do eixo esquerdo';
	@override String get rightAxisName => 'Nome do eixo direito';
	@override String get axisNameHelper => 'Opcional: nome automático se estiver vazio';
	@override String trendLegend({required Object value}) => 'Tendência: ${value} / mês';
	@override String get save => 'Guardar';
	@override String get edit => 'Modificar';
	@override String deleteConfirm({required Object title}) => 'Eliminar o gráfico «${title}»?';
	@override String get noCharts => 'Nenhum bloco';
	@override late final _TranslationsStatisticsChartMetricsPt metrics = _TranslationsStatisticsChartMetricsPt._(_root);
	@override late final _TranslationsStatisticsChartAggregationsPt aggregations = _TranslationsStatisticsChartAggregationsPt._(_root);
	@override late final _TranslationsStatisticsChartSeriesLabelPt seriesLabel = _TranslationsStatisticsChartSeriesLabelPt._(_root);
}

// Path: statistics.stationsRanking
class _TranslationsStatisticsStationsRankingPt implements TranslationsStatisticsStationsRankingFr {
	_TranslationsStatisticsStationsRankingPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Postos mais baratos';
	@override String get notEnoughData => 'São necessários pelo menos dois postos localizados com um preço neste período';
	@override String showAll({required Object count}) => 'Mostrar tudo (${count})';
	@override String get showLess => 'Mostrar menos';
	@override String fillUps({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(n,
		one: '${n} abastecimento',
		other: '${n} abastecimentos',
	);
}

// Path: statistics.stationsMap
class _TranslationsStatisticsStationsMapPt implements TranslationsStatisticsStationsMapFr {
	_TranslationsStatisticsStationsMapPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mapa dos abastecimentos';
	@override String get empty => 'Nenhum abastecimento com localização neste período';
	@override String get offline => 'Não é possível carregar o mapa sem ligação';
	@override String get partiallyOffline => 'Sem ligação: mapa incompleto';
	@override String get unavailable => 'O mapa está indisponível de momento';
	@override String get retry => 'Tentar novamente';
	@override String get open => 'Abrir o mapa em ecrã inteiro';
	@override String get averagePrice => 'Preço médio';
	@override String get lastFillUp => 'Último abastecimento';
}

// Path: settings.data.csvImport
class _TranslationsSettingsDataCsvImportPt implements TranslationsSettingsDataCsvImportFr {
	_TranslationsSettingsDataCsvImportPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String added({required Object added}) => 'Abastecimentos importados: ${added}';
	@override String addedAndSkipped({required Object added, required Object skipped}) => 'Abastecimentos importados: ${added}. Já presentes, ignorados: ${skipped}.';
	@override String get nothingNew => 'Todos os abastecimentos deste ficheiro já estão na app.';
	@override String get noFillUp => 'Este ficheiro não contém nenhum abastecimento.';
	@override String get invalidFile => 'Este ficheiro não é uma exportação de abastecimentos do Asek, ou as suas colunas mudaram. Nada foi importado.';
	@override String invalidLine({required Object line, required Object value}) => 'Linha ${line} ilegível: «${value}». Nada foi importado.';
}

// Path: settings.privacy.sections.0
class _TranslationsSettingsPrivacy$sections$0i0$Pt implements TranslationsSettingsPrivacy$sections$0i0$Fr {
	_TranslationsSettingsPrivacy$sections$0i0$Pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Os seus dados ficam no seu telemóvel';
	@override String get text => 'Os seus abastecimentos (data, preço, volume, distância, quilometragem, local) e as suas definições são guardados no seu telemóvel. O Asek não tem contas, publicidade nem ferramentas de análise. A app não envia os seus dados ao programador, que não tem nenhum servidor para os receber.';
}

// Path: settings.privacy.sections.1
class _TranslationsSettingsPrivacy$sections$0i1$Pt implements TranslationsSettingsPrivacy$sections$0i1$Fr {
	_TranslationsSettingsPrivacy$sections$0i1$Pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'A sua localização';
	@override String get text => 'A localização é facultativa: pode escrever o endereço ou deixar o local vazio. Se a permitir, só é lida enquanto o formulário de um abastecimento está aberto, para preencher o seu local, nunca em segundo plano. Pode retirar esta permissão nas definições do Android.';
}

// Path: settings.privacy.sections.2
class _TranslationsSettingsPrivacy$sections$0i2$Pt implements TranslationsSettingsPrivacy$sections$0i2$Fr {
	_TranslationsSettingsPrivacy$sections$0i2$Pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'A pesquisa de endereços';
	@override String get text => 'Para encontrar um endereço a partir de uma localização, ou o inverso, a app envia essa localização ou esse endereço ao serviço de endereços do Android, geralmente fornecido pela Google, que o trata segundo a sua própria política de privacidade.';
}

// Path: settings.privacy.sections.3
class _TranslationsSettingsPrivacy$sections$0i3$Pt implements TranslationsSettingsPrivacy$sections$0i3$Fr {
	_TranslationsSettingsPrivacy$sections$0i3$Pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'O mapa';
	@override String get text => 'O mapa dos abastecimentos é transferido dos servidores do OpenStreetMap. Como qualquer site, estes recebem o seu endereço IP, o nome da app e as zonas do mapa apresentadas, mas não a lista dos seus abastecimentos. A política deles: https://osmfoundation.org/wiki/Privacy_Policy';
}

// Path: settings.privacy.sections.4
class _TranslationsSettingsPrivacy$sections$0i4$Pt implements TranslationsSettingsPrivacy$sections$0i4$Fr {
	_TranslationsSettingsPrivacy$sections$0i4$Pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Exportações e cópias de segurança';
	@override String get text => 'Os ficheiros que exporta são guardados onde escolher. Não estão encriptados e contêm os locais dos seus abastecimentos: partilhe-os com cuidado. Se a cópia de segurança do Android estiver ativada no seu telemóvel, pode copiar os dados da app para a sua conta Google.';
}

// Path: settings.privacy.sections.5
class _TranslationsSettingsPrivacy$sections$0i5$Pt implements TranslationsSettingsPrivacy$sections$0i5$Fr {
	_TranslationsSettingsPrivacy$sections$0i5$Pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Conservação e eliminação';
	@override String get text => 'Os seus dados são conservados até os eliminar: um abastecimento a partir do histórico, ou tudo a partir das definições, na secção de dados. Desinstalar a app também os apaga do telemóvel. Os ficheiros exportados e as cópias de segurança do Android têm de ser eliminados separadamente.';
}

// Path: settings.privacy.sections.6
class _TranslationsSettingsPrivacy$sections$0i6$Pt implements TranslationsSettingsPrivacy$sections$0i6$Fr {
	_TranslationsSettingsPrivacy$sections$0i6$Pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Segurança';
	@override String get text => 'Os dados são guardados no espaço privado da app, ao qual as outras apps não têm acesso. O mapa é transferido através de uma ligação encriptada (HTTPS).';
}

// Path: settings.privacy.sections.7
class _TranslationsSettingsPrivacy$sections$0i7$Pt implements TranslationsSettingsPrivacy$sections$0i7$Fr {
	_TranslationsSettingsPrivacy$sections$0i7$Pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Google Play';
	@override String get text => 'Se instalar a app a partir do Google Play, a Google pode fornecer ao programador estatísticas e relatórios de falhas que não o identificam, consoante as definições do seu telemóvel.';
}

// Path: settings.privacy.sections.8
class _TranslationsSettingsPrivacy$sections$0i8$Pt implements TranslationsSettingsPrivacy$sections$0i8$Fr {
	_TranslationsSettingsPrivacy$sections$0i8$Pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Contacto e alterações';
	@override String get text => 'O programador do Asek é Timothee-VIARD no GitHub. Para qualquer questão sobre os seus dados: https://github.com/Timothee-VIARD/StatisFuel/issues\nEssa página é pública: não escreva lá informações pessoais. Se esta política mudar, a nova versão e a sua data serão apresentadas aqui.';
}

// Path: consumption.place.permission
class _TranslationsConsumptionPlacePermissionPt implements TranslationsConsumptionPlacePermissionFr {
	_TranslationsConsumptionPlacePermissionPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Usar a sua localização?';
	@override String get text => 'A sua localização serve para preencher o local do abastecimento e mostrá-lo no mapa. Só é lida quando adiciona ou altera um abastecimento, e é guardada no seu telemóvel. O serviço de endereços do Android recebe-a para encontrar o endereço.\n\nDepois de permitir o acesso, o local será preenchido automaticamente em cada novo abastecimento.';
	@override String get accept => 'Continuar';
	@override String get refuse => 'Agora não';
}

// Path: statistics.chart.kind
class _TranslationsStatisticsChartKindPt implements TranslationsStatisticsChartKindFr {
	_TranslationsStatisticsChartKindPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get line => 'Linha';
	@override String get bar => 'Barras';
}

// Path: statistics.chart.styles
class _TranslationsStatisticsChartStylesPt implements TranslationsStatisticsChartStylesFr {
	_TranslationsStatisticsChartStylesPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get main => 'Principal';
	@override String get light => 'Discreto';
}

// Path: statistics.chart.metrics
class _TranslationsStatisticsChartMetricsPt implements TranslationsStatisticsChartMetricsFr {
	_TranslationsStatisticsChartMetricsPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get litersPer100km => 'Consumo';
	@override String get costPerKm => 'Custo por km';
	@override String get pricePerLiter => 'Preço por litro';
	@override String get totalPrice => 'Despesa';
	@override String get liters => 'Volume';
	@override String get distance => 'Distância';
	@override String get fillUps => 'Número de abastecimentos';
}

// Path: statistics.chart.aggregations
class _TranslationsStatisticsChartAggregationsPt implements TranslationsStatisticsChartAggregationsFr {
	_TranslationsStatisticsChartAggregationsPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get perFillUp => 'Por abastecimento';
	@override String get monthlySum => 'Total mensal';
	@override String get monthlyAverage => 'Média mensal';
}

// Path: statistics.chart.seriesLabel
class _TranslationsStatisticsChartSeriesLabelPt implements TranslationsStatisticsChartSeriesLabelFr {
	_TranslationsStatisticsChartSeriesLabelPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String movingAverage({required Object metric, required Object count}) => '${metric} (média de ${count} abastecimentos)';
	@override String monthlySum({required Object metric}) => '${metric} (total/mês)';
	@override String monthlyAverage({required Object metric}) => '${metric} (média/mês)';
}

/// The flat map containing all translations for locale <pt>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsPt {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'app_title' => 'Asek',
			'global.loading' => 'A carregar...',
			'global.forms.required' => 'Este campo é obrigatório',
			'global.forms.invalid' => 'Este campo é inválido',
			'global.forms.save' => 'Guardar',
			'global.forms.cancel' => 'Cancelar',
			'global.forms.success' => 'Guardado com sucesso',
			'global.forms.error' => 'Ocorreu um erro',
			'global.forms.notSpecified' => 'Não especificado',
			'global.date.noDate' => 'Data desconhecida',
			'global.date.formatReadable' => 'd \'de\' MMMM \'de\' yyyy',
			'global.date.monthFormat' => 'MMMM',
			'global.date.monthShortFormat' => 'MMM',
			'global.date.monthYearFormat' => 'MMMM \'de\' yyyy',
			'global.tiles.restoreDefaults' => 'Restaurar os blocos predefinidos',
			'global.tiles.deleteAll' => 'Eliminar todos os blocos',
			'global.confirm' => 'Confirmar',
			'global.delete' => 'Eliminar',
			'global.deleteAll' => 'Eliminar tudo',
			'global.yes' => 'Sim',
			'global.no' => 'Não',
			'global.csv.saveTitle' => 'Guardar o ficheiro CSV',
			'global.csv.exportCancelled' => 'Exportação cancelada',
			'global.csv.importCancelled' => 'Nenhum ficheiro selecionado',
			'global.loadError' => 'Não foi possível ler os seus abastecimentos.',
			'global.retry' => 'Tentar novamente',
			'settings.title' => 'Definições',
			'settings.appearance' => 'Aspeto',
			'settings.changeTheme' => 'Alterar o tema',
			'settings.themes.system' => 'Sistema',
			'settings.themes.light' => 'Claro',
			'settings.themes.dark' => 'Escuro',
			'settings.region' => 'Idioma e região',
			'settings.language' => 'Idioma',
			'settings.dateFormat' => 'Formato da data',
			'settings.currency' => 'Moeda',
			'settings.automatic' => 'Automático',
			'settings.automaticValue' => ({required Object value}) => 'Automático (${value})',
			'settings.languageHint' => 'Automático: idioma do telemóvel.',
			'settings.dateFormatHint' => 'Automático: segue o idioma.',
			'settings.currencyHint' => 'Automático: segue a região do telemóvel. Os montantes já introduzidos não são convertidos.',
			'settings.data.title' => 'Dados',
			'settings.data.exportProfile' => 'Exportar o perfil completo',
			'settings.data.exportProfileHint' => 'Abastecimentos, blocos e definições, para recuperar tudo após uma reinstalação.',
			'settings.data.importProfile' => 'Importar um perfil',
			'settings.data.importProfileHint' => 'Substitui todos os dados atuais.',
			'settings.data.exportFillUps' => 'Exportar os abastecimentos',
			'settings.data.exportFillUpsHint' => 'Ficheiro CSV, legível numa folha de cálculo.',
			'settings.data.importFillUps' => 'Importar abastecimentos',
			'settings.data.importFillUpsHint' => 'Adiciona os abastecimentos de um ficheiro CSV aos da app.',
			'settings.data.deleteFillUps' => 'Eliminar todos os abastecimentos',
			'settings.data.deleteFillUpsHint' => 'Mantém os blocos e as definições.',
			'settings.data.reset' => 'Repor a aplicação',
			'settings.data.resetHint' => 'Apaga os abastecimentos, os blocos e as definições.',
			'settings.data.importConfirm' => ({required Object date, required Object count, required Object current}) => 'Perfil de ${date}, com ${count} abastecimentos. Substituirá os seus dados atuais: ${current} abastecimentos, blocos e definições.',
			'settings.data.replace' => 'Substituir',
			'settings.data.resetConfirm' => 'Apagar definitivamente todos os seus abastecimentos, blocos e definições? Lembre-se de exportar antes o seu perfil.',
			'settings.data.resetAction' => 'Repor',
			'settings.data.profileExported' => 'Perfil exportado',
			'settings.data.profileImported' => 'Perfil importado',
			'settings.data.resetDone' => 'Aplicação reposta',
			'settings.data.invalidProfile' => 'Este ficheiro não é um perfil Asek válido.',
			'settings.data.newerProfile' => 'Este perfil vem de uma versão mais recente: atualize a app.',
			'settings.data.csvImport.added' => ({required Object added}) => 'Abastecimentos importados: ${added}',
			'settings.data.csvImport.addedAndSkipped' => ({required Object added, required Object skipped}) => 'Abastecimentos importados: ${added}. Já presentes, ignorados: ${skipped}.',
			'settings.data.csvImport.nothingNew' => 'Todos os abastecimentos deste ficheiro já estão na app.',
			'settings.data.csvImport.noFillUp' => 'Este ficheiro não contém nenhum abastecimento.',
			'settings.data.csvImport.invalidFile' => 'Este ficheiro não é uma exportação de abastecimentos do Asek, ou as suas colunas mudaram. Nada foi importado.',
			'settings.data.csvImport.invalidLine' => ({required Object line, required Object value}) => 'Linha ${line} ilegível: «${value}». Nada foi importado.',
			'settings.privacy.section' => 'Privacidade',
			'settings.privacy.title' => 'Política de privacidade',
			'settings.privacy.hint' => 'O que a app faz com os seus dados.',
			'settings.privacy.updated' => 'Última atualização: 24 de dezembro de 2026',
			'settings.privacy.sections.0.title' => 'Os seus dados ficam no seu telemóvel',
			'settings.privacy.sections.0.text' => 'Os seus abastecimentos (data, preço, volume, distância, quilometragem, local) e as suas definições são guardados no seu telemóvel. O Asek não tem contas, publicidade nem ferramentas de análise. A app não envia os seus dados ao programador, que não tem nenhum servidor para os receber.',
			'settings.privacy.sections.1.title' => 'A sua localização',
			'settings.privacy.sections.1.text' => 'A localização é facultativa: pode escrever o endereço ou deixar o local vazio. Se a permitir, só é lida enquanto o formulário de um abastecimento está aberto, para preencher o seu local, nunca em segundo plano. Pode retirar esta permissão nas definições do Android.',
			'settings.privacy.sections.2.title' => 'A pesquisa de endereços',
			'settings.privacy.sections.2.text' => 'Para encontrar um endereço a partir de uma localização, ou o inverso, a app envia essa localização ou esse endereço ao serviço de endereços do Android, geralmente fornecido pela Google, que o trata segundo a sua própria política de privacidade.',
			'settings.privacy.sections.3.title' => 'O mapa',
			'settings.privacy.sections.3.text' => 'O mapa dos abastecimentos é transferido dos servidores do OpenStreetMap. Como qualquer site, estes recebem o seu endereço IP, o nome da app e as zonas do mapa apresentadas, mas não a lista dos seus abastecimentos. A política deles: https://osmfoundation.org/wiki/Privacy_Policy',
			'settings.privacy.sections.4.title' => 'Exportações e cópias de segurança',
			'settings.privacy.sections.4.text' => 'Os ficheiros que exporta são guardados onde escolher. Não estão encriptados e contêm os locais dos seus abastecimentos: partilhe-os com cuidado. Se a cópia de segurança do Android estiver ativada no seu telemóvel, pode copiar os dados da app para a sua conta Google.',
			'settings.privacy.sections.5.title' => 'Conservação e eliminação',
			'settings.privacy.sections.5.text' => 'Os seus dados são conservados até os eliminar: um abastecimento a partir do histórico, ou tudo a partir das definições, na secção de dados. Desinstalar a app também os apaga do telemóvel. Os ficheiros exportados e as cópias de segurança do Android têm de ser eliminados separadamente.',
			'settings.privacy.sections.6.title' => 'Segurança',
			'settings.privacy.sections.6.text' => 'Os dados são guardados no espaço privado da app, ao qual as outras apps não têm acesso. O mapa é transferido através de uma ligação encriptada (HTTPS).',
			'settings.privacy.sections.7.title' => 'Google Play',
			'settings.privacy.sections.7.text' => 'Se instalar a app a partir do Google Play, a Google pode fornecer ao programador estatísticas e relatórios de falhas que não o identificam, consoante as definições do seu telemóvel.',
			'settings.privacy.sections.8.title' => 'Contacto e alterações',
			'settings.privacy.sections.8.text' => 'O programador do Asek é Timothee-VIARD no GitHub. Para qualquer questão sobre os seus dados: https://github.com/Timothee-VIARD/StatisFuel/issues\nEssa página é pública: não escreva lá informações pessoais. Se esta política mudar, a nova versão e a sua data serão apresentadas aqui.',
			'unit.distance' => 'km',
			'unit.volume' => 'L',
			'unit.litersPer100km' => 'L/100km',
			'unit.fillUps' => 'abastecimentos',
			'consumption.warningDeleteAll' => 'Tem a certeza de que quer eliminar todos os abastecimentos?',
			'consumption.noData' => 'Os seus abastecimentos aparecerão aqui.',
			'consumption.totalPrice' => 'Preço total',
			'consumption.volume' => 'Volume',
			'consumption.liters' => 'Litros',
			'consumption.distance' => 'Distância',
			'consumption.mileage' => 'Quilometragem',
			'consumption.pricePerLiter' => 'Preço/Litro',
			'consumption.modify' => 'Modificar',
			'consumption.place.label' => 'Local',
			'consumption.place.utiliserMaPositionActuelle' => 'Usar a minha localização atual',
			'consumption.place.hint' => 'Morada ou cidade',
			'consumption.place.unavailable' => 'Localização indisponível, pode escrever a morada.',
			'consumption.place.notFound' => 'Morada não encontrada: será guardada tal como está.',
			'consumption.place.permission.title' => 'Usar a sua localização?',
			'consumption.place.permission.text' => 'A sua localização serve para preencher o local do abastecimento e mostrá-lo no mapa. Só é lida quando adiciona ou altera um abastecimento, e é guardada no seu telemóvel. O serviço de endereços do Android recebe-a para encontrar o endereço.\n\nDepois de permitir o acesso, o local será preenchido automaticamente em cada novo abastecimento.',
			'consumption.place.permission.accept' => 'Continuar',
			'consumption.place.permission.refuse' => 'Agora não',
			'consumption.date' => 'Data',
			'consumption.newConsumption' => 'Novo abastecimento',
			'consumption.form.newTitle' => 'Novo abastecimento',
			'consumption.form.editTitle' => 'Modificar o abastecimento',
			'consumption.form.close' => 'Fechar',
			'consumption.form.fuel' => 'Combustível',
			'consumption.form.trip' => 'Trajeto',
			'consumption.form.computed' => 'Calculado',
			'consumption.form.partialHint' => 'O depósito não ficou cheio',
			'consumption.form.partialPending' => 'O consumo será calculado no próximo depósito cheio.',
			'consumption.form.partialIncluded' => 'Inclui os abastecimentos parciais anteriores',
			'consumption.form.previousMileage' => ({required Object value}) => 'Leitura anterior: ${value}',
			'consumption.form.deleteConfirm' => ({required Object date}) => 'Eliminar o abastecimento de ${date}?',
			'consumption.form.discardConfirm' => 'Fechar sem guardar as alterações?',
			'consumption.form.discard' => 'Não guardar',
			'consumption.form.saveError' => 'Não foi possível guardar o abastecimento. Os seus dados continuam aqui: tente novamente.',
			'consumption.incomplete' => 'Abastecimento incompleto',
			'consumption.partial' => 'Abastecimento parcial',
			'dashboard.title' => 'Painel',
			'dashboard.averageConsumption' => 'Consumo médio',
			'dashboard.averageCostPerKm' => 'Custo médio por km',
			'dashboard.addConsumption' => 'Adicionar um abastecimento',
			'dashboard.lastConsumptionInfo' => 'Dados do último abastecimento',
			'dashboard.averageDistanceBetweenFillUps' => 'Distância média entre abastecimentos',
			'dashboard.estimatedDistanceBeforeNextFillUp' => 'Distância estimada até ao próximo abastecimento',
			'dashboard.distanceDriven' => 'Distância percorrida',
			'dashboard.expense' => 'Despesa',
			'dashboard.fillUps' => 'Número de abastecimentos',
			'dashboard.date' => 'Data',
			'dashboard.literPrice' => 'Preço por litro',
			'dashboard.volume' => 'Volume',
			'dashboard.cost' => 'Custo',
			'dashboard.distance' => 'Distância',
			'dashboard.consumption' => 'Consumo',
			'dashboard.quickAction' => 'Ação rápida',
			'dashboard.info' => 'Informação',
			'dashboard.comparedToAverage' => ({required Object period}) => 'em relação à média ${period}',
			'dashboard.edit.title' => 'Modificar o painel',
			'dashboard.edit.period' => 'Período das métricas',
			'dashboard.edit.done' => 'Concluir',
			'dashboard.edit.deleteAllConfirm' => 'Eliminar todos os blocos do painel? Poderá voltar a adicioná-los ou restaurar os predefinidos.',
			'dashboard.edit.cards' => 'Cartões apresentados',
			'dashboard.edit.cardsHint' => 'Arraste um cartão para o mover.',
			'dashboard.edit.available' => 'Cartões para adicionar',
			'dashboard.edit.allAdded' => 'Todos os cartões são apresentados.',
			'dashboard.edit.empty' => 'Nenhum cartão apresentado',
			'dashboard.edit.add' => 'Adicionar o cartão',
			'dashboard.edit.remove' => 'Remover o cartão',
			'dashboard.edit.expand' => 'Expandir para duas colunas',
			'dashboard.edit.shrink' => 'Reduzir para uma coluna',
			'dashboard.welcome.title' => 'Boas-vindas!',
			'dashboard.welcome.text' => 'Registe cada abastecimento, a app calcula o resto.',
			'dashboard.welcome.consumption' => 'O seu consumo, abastecimento após abastecimento',
			'dashboard.welcome.costs' => 'Quanto lhe custa realmente cada quilómetro',
			'dashboard.welcome.privacy' => 'Os seus abastecimentos ficam no seu telemóvel, sem conta',
			'dashboard.welcome.addFirst' => 'Adicionar o meu primeiro abastecimento',
			'dashboard.welcome.importProfile' => 'Já tenho um perfil exportado',
			'history.title' => 'Histórico',
			'history.messages.updated' => 'Abastecimento atualizado',
			'history.messages.deleted' => 'Abastecimento eliminado',
			'history.messages.deletedAll' => 'Todos os abastecimentos eliminados',
			'history.messages.exported' => 'Exportação CSV concluída',
			'history.messages.deleteError' => 'Não foi possível eliminar o abastecimento.',
			'history.filters.title' => 'Filtrar',
			'history.filters.allDates' => 'Todas as datas',
			'history.filters.station' => 'Posto',
			'history.filters.showAllStations' => ({required Object count}) => 'Mostrar os ${count} postos',
			'history.filters.reset' => 'Repor',
			'history.filters.apply' => ({required Object count}) => 'Ver resultados (${count})',
			'history.filters.results' => ({required Object count, required Object total}) => 'Resultados: ${count} de ${total}',
			'history.filters.noResults' => 'Nenhum abastecimento corresponde aos filtros',
			'history.calendar.show' => 'Vista de calendário',
			'history.calendar.showList' => 'Vista de lista',
			'history.calendar.empty' => 'Nenhum abastecimento neste mês',
			'period.threeMonths' => '3 meses',
			'period.sixMonths' => '6 meses',
			'period.oneYear' => '1 ano',
			'period.all' => 'Tudo',
			'period.range.threeMonths' => 'em 3 meses',
			'period.range.sixMonths' => 'em 6 meses',
			'period.range.oneYear' => 'em 1 ano',
			'period.range.all' => 'desde o início',
			'statistics.title' => 'Estatísticas',
			'statistics.average' => 'Média',
			'statistics.noDataForPeriod' => 'Sem dados neste período',
			'statistics.consumptionChart.title' => 'Consumo (L/100km)',
			'statistics.consumptionChart.fillUp' => 'Abastecimento',
			'statistics.consumptionChart.movingAverage' => ({required Object count}) => 'Média de ${count} abastecimentos',
			'statistics.expensesChart.title' => 'Despesas mensais',
			'statistics.pricePerLiterChart.title' => 'Preço por litro',
			'statistics.costPerKmChart.title' => 'Custo por km',
			'statistics.edit.title' => 'Modificar as estatísticas',
			'statistics.edit.hint' => 'Arraste um bloco para o mover.',
			'statistics.edit.deleteAllConfirm' => 'Eliminar todos os blocos da página, incluindo os seus gráficos? Poderá restaurar os blocos predefinidos.',
			'statistics.edit.done' => 'Concluir',
			'statistics.monthlyComparison.title' => 'Comparação mensal',
			'statistics.monthlyComparison.subtitle' => 'Despesa do último mês completo, em comparação com o ano anterior',
			'statistics.monthlyComparison.notEnoughData' => 'Ainda sem comparação: nenhuma despesa num dos dois meses',
			'statistics.bestWorstFillUp.title' => 'Melhor e pior abastecimento',
			'statistics.bestWorstFillUp.best' => 'Melhor',
			'statistics.bestWorstFillUp.worst' => 'Pior',
			'statistics.bestWorstFillUp.notEnoughData' => 'São necessários pelo menos dois abastecimentos neste período',
			'statistics.chart.add' => 'Adicionar um gráfico',
			'statistics.chart.newTitle' => 'Novo gráfico',
			'statistics.chart.editTitle' => 'Modificar o gráfico',
			'statistics.chart.preview' => 'Pré-visualização',
			'statistics.chart.title' => 'Título',
			'statistics.chart.titleHint' => 'Ex.: Preço por litro',
			'statistics.chart.type' => 'Tipo',
			'statistics.chart.kind.line' => 'Linha',
			'statistics.chart.kind.bar' => 'Barras',
			'statistics.chart.data' => 'Dados',
			'statistics.chart.addSeries' => 'Adicionar dados',
			'statistics.chart.removeSeries' => 'Remover estes dados',
			'statistics.chart.metric' => 'Dado',
			'statistics.chart.aggregation' => 'Agrupamento',
			'statistics.chart.movingAverage' => 'Média móvel',
			'statistics.chart.movingAverageNone' => 'Nenhuma',
			'statistics.chart.movingAverageCount' => ({required Object count}) => 'De ${count} abastecimentos',
			'statistics.chart.style' => 'Estilo',
			'statistics.chart.styles.main' => 'Principal',
			'statistics.chart.styles.light' => 'Discreto',
			'statistics.chart.color' => 'Cor',
			'statistics.chart.options' => 'Opções',
			'statistics.chart.averageLine' => 'Linha da média',
			'statistics.chart.yFromZero' => 'Eixo vertical a partir de 0',
			'statistics.chart.trend' => 'Linha de tendência',
			'statistics.chart.separateScale' => 'Escala separada (eixo direito)',
			'statistics.chart.separateScaleForced' => 'Unidade diferente da dos primeiros dados',
			'statistics.chart.leftAxisName' => 'Nome do eixo esquerdo',
			'statistics.chart.rightAxisName' => 'Nome do eixo direito',
			'statistics.chart.axisNameHelper' => 'Opcional: nome automático se estiver vazio',
			'statistics.chart.trendLegend' => ({required Object value}) => 'Tendência: ${value} / mês',
			'statistics.chart.save' => 'Guardar',
			'statistics.chart.edit' => 'Modificar',
			'statistics.chart.deleteConfirm' => ({required Object title}) => 'Eliminar o gráfico «${title}»?',
			'statistics.chart.noCharts' => 'Nenhum bloco',
			'statistics.chart.metrics.litersPer100km' => 'Consumo',
			'statistics.chart.metrics.costPerKm' => 'Custo por km',
			'statistics.chart.metrics.pricePerLiter' => 'Preço por litro',
			'statistics.chart.metrics.totalPrice' => 'Despesa',
			'statistics.chart.metrics.liters' => 'Volume',
			'statistics.chart.metrics.distance' => 'Distância',
			'statistics.chart.metrics.fillUps' => 'Número de abastecimentos',
			'statistics.chart.aggregations.perFillUp' => 'Por abastecimento',
			'statistics.chart.aggregations.monthlySum' => 'Total mensal',
			'statistics.chart.aggregations.monthlyAverage' => 'Média mensal',
			'statistics.chart.seriesLabel.movingAverage' => ({required Object metric, required Object count}) => '${metric} (média de ${count} abastecimentos)',
			'statistics.chart.seriesLabel.monthlySum' => ({required Object metric}) => '${metric} (total/mês)',
			'statistics.chart.seriesLabel.monthlyAverage' => ({required Object metric}) => '${metric} (média/mês)',
			'statistics.stationsRanking.title' => 'Postos mais baratos',
			'statistics.stationsRanking.notEnoughData' => 'São necessários pelo menos dois postos localizados com um preço neste período',
			'statistics.stationsRanking.showAll' => ({required Object count}) => 'Mostrar tudo (${count})',
			'statistics.stationsRanking.showLess' => 'Mostrar menos',
			'statistics.stationsRanking.fillUps' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(n, one: '${n} abastecimento', other: '${n} abastecimentos', ), 
			'statistics.stationsMap.title' => 'Mapa dos abastecimentos',
			'statistics.stationsMap.empty' => 'Nenhum abastecimento com localização neste período',
			'statistics.stationsMap.offline' => 'Não é possível carregar o mapa sem ligação',
			'statistics.stationsMap.partiallyOffline' => 'Sem ligação: mapa incompleto',
			'statistics.stationsMap.unavailable' => 'O mapa está indisponível de momento',
			'statistics.stationsMap.retry' => 'Tentar novamente',
			'statistics.stationsMap.open' => 'Abrir o mapa em ecrã inteiro',
			'statistics.stationsMap.averagePrice' => 'Preço médio',
			'statistics.stationsMap.lastFillUp' => 'Último abastecimento',
			'statistics.noFillUp' => 'As suas estatísticas aparecerão aqui após o primeiro abastecimento.',
			_ => null,
		};
	}
}
