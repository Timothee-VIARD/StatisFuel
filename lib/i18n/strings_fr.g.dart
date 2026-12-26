///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsFr = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.fr,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <fr>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	dynamic operator[](String key) => $meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations

	/// fr: 'Asek'
	String get app_title => 'Asek';

	late final TranslationsGlobalFr global = TranslationsGlobalFr._(_root);
	late final TranslationsSettingsFr settings = TranslationsSettingsFr._(_root);
	late final TranslationsUnitFr unit = TranslationsUnitFr._(_root);
	late final TranslationsConsumptionFr consumption = TranslationsConsumptionFr._(_root);
	late final TranslationsDashboardFr dashboard = TranslationsDashboardFr._(_root);
	late final TranslationsHistoryFr history = TranslationsHistoryFr._(_root);
	late final TranslationsPeriodFr period = TranslationsPeriodFr._(_root);
	late final TranslationsStatisticsFr statistics = TranslationsStatisticsFr._(_root);
}

// Path: global
class TranslationsGlobalFr {
	TranslationsGlobalFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Chargement...'
	String get loading => 'Chargement...';

	late final TranslationsGlobalFormsFr forms = TranslationsGlobalFormsFr._(_root);
	late final TranslationsGlobalDateFr date = TranslationsGlobalDateFr._(_root);
	late final TranslationsGlobalTilesFr tiles = TranslationsGlobalTilesFr._(_root);

	/// fr: 'Confirmer'
	String get confirm => 'Confirmer';

	/// fr: 'Supprimer'
	String get delete => 'Supprimer';

	/// fr: 'Tout supprimer'
	String get deleteAll => 'Tout supprimer';

	/// fr: 'Oui'
	String get yes => 'Oui';

	/// fr: 'Non'
	String get no => 'Non';

	late final TranslationsGlobalCsvFr csv = TranslationsGlobalCsvFr._(_root);

	/// fr: 'Impossible de lire vos pleins.'
	String get loadError => 'Impossible de lire vos pleins.';

	/// fr: 'Réessayer'
	String get retry => 'Réessayer';
}

// Path: settings
class TranslationsSettingsFr {
	TranslationsSettingsFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Paramètres'
	String get title => 'Paramètres';

	/// fr: 'Apparence'
	String get appearance => 'Apparence';

	/// fr: 'Changer le thème'
	String get changeTheme => 'Changer le thème';

	late final TranslationsSettingsThemesFr themes = TranslationsSettingsThemesFr._(_root);

	/// fr: 'Langue et région'
	String get region => 'Langue et région';

	/// fr: 'Langue'
	String get language => 'Langue';

	/// fr: 'Format de la date'
	String get dateFormat => 'Format de la date';

	/// fr: 'Devise'
	String get currency => 'Devise';

	/// fr: 'Automatique'
	String get automatic => 'Automatique';

	/// fr: 'Automatique ($value)'
	String automaticValue({required Object value}) => 'Automatique (${value})';

	/// fr: 'Automatique : langue du téléphone.'
	String get languageHint => 'Automatique : langue du téléphone.';

	/// fr: 'Automatique : suit la langue.'
	String get dateFormatHint => 'Automatique : suit la langue.';

	/// fr: 'Automatique : suit la région du téléphone. Les montants déjà saisis ne sont pas convertis.'
	String get currencyHint => 'Automatique : suit la région du téléphone. Les montants déjà saisis ne sont pas convertis.';

	late final TranslationsSettingsDataFr data = TranslationsSettingsDataFr._(_root);
	late final TranslationsSettingsPrivacyFr privacy = TranslationsSettingsPrivacyFr._(_root);
}

// Path: unit
class TranslationsUnitFr {
	TranslationsUnitFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'km'
	String get distance => 'km';

	/// fr: 'L'
	String get volume => 'L';

	/// fr: 'L/100km'
	String get litersPer100km => 'L/100km';

	/// fr: 'pleins'
	String get fillUps => 'pleins';
}

// Path: consumption
class TranslationsConsumptionFr {
	TranslationsConsumptionFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Êtes-vous sûr de vouloir supprimer toutes les consommations ?'
	String get warningDeleteAll => 'Êtes-vous sûr de vouloir supprimer toutes les consommations ?';

	/// fr: 'Vos pleins apparaîtront ici.'
	String get noData => 'Vos pleins apparaîtront ici.';

	/// fr: 'Prix total'
	String get totalPrice => 'Prix total';

	/// fr: 'Volume'
	String get volume => 'Volume';

	/// fr: 'Litres'
	String get liters => 'Litres';

	/// fr: 'Distance'
	String get distance => 'Distance';

	/// fr: 'Kilométrage'
	String get mileage => 'Kilométrage';

	/// fr: 'Prix/Litre'
	String get pricePerLiter => 'Prix/Litre';

	/// fr: 'Modifier'
	String get modify => 'Modifier';

	late final TranslationsConsumptionPlaceFr place = TranslationsConsumptionPlaceFr._(_root);

	/// fr: 'Date'
	String get date => 'Date';

	/// fr: 'Nouvelle consommation'
	String get newConsumption => 'Nouvelle consommation';

	late final TranslationsConsumptionFormFr form = TranslationsConsumptionFormFr._(_root);

	/// fr: 'Consommation incomplète'
	String get incomplete => 'Consommation incomplète';

	/// fr: 'Plein partiel'
	String get partial => 'Plein partiel';
}

// Path: dashboard
class TranslationsDashboardFr {
	TranslationsDashboardFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Dashboard'
	String get title => 'Dashboard';

	/// fr: 'Consommation moyenne'
	String get averageConsumption => 'Consommation moyenne';

	/// fr: 'Coût moyen par km'
	String get averageCostPerKm => 'Coût moyen par km';

	/// fr: 'Ajouter un plein'
	String get addConsumption => 'Ajouter un plein';

	/// fr: 'Infos sur le dernier plein'
	String get lastConsumptionInfo => 'Infos sur le dernier plein';

	/// fr: 'Distance moyenne entre les pleins'
	String get averageDistanceBetweenFillUps => 'Distance moyenne entre les pleins';

	/// fr: 'Distance estimée avant le prochain plein'
	String get estimatedDistanceBeforeNextFillUp => 'Distance estimée avant le prochain plein';

	/// fr: 'Distance parcourue'
	String get distanceDriven => 'Distance parcourue';

	/// fr: 'Dépense'
	String get expense => 'Dépense';

	/// fr: 'Nombre de pleins'
	String get fillUps => 'Nombre de pleins';

	/// fr: 'Date'
	String get date => 'Date';

	/// fr: 'Prix du litre'
	String get literPrice => 'Prix du litre';

	/// fr: 'Volume'
	String get volume => 'Volume';

	/// fr: 'Coût'
	String get cost => 'Coût';

	/// fr: 'Distance'
	String get distance => 'Distance';

	/// fr: 'Consommation'
	String get consumption => 'Consommation';

	/// fr: 'Action rapide'
	String get quickAction => 'Action rapide';

	/// fr: 'Information'
	String get info => 'Information';

	/// fr: 'par rapport à la moyenne $period'
	String comparedToAverage({required Object period}) => 'par rapport à la moyenne ${period}';

	late final TranslationsDashboardEditFr edit = TranslationsDashboardEditFr._(_root);
	late final TranslationsDashboardWelcomeFr welcome = TranslationsDashboardWelcomeFr._(_root);
}

// Path: history
class TranslationsHistoryFr {
	TranslationsHistoryFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Historique'
	String get title => 'Historique';

	late final TranslationsHistoryMessagesFr messages = TranslationsHistoryMessagesFr._(_root);
	late final TranslationsHistoryFiltersFr filters = TranslationsHistoryFiltersFr._(_root);
	late final TranslationsHistoryCalendarFr calendar = TranslationsHistoryCalendarFr._(_root);
}

// Path: period
class TranslationsPeriodFr {
	TranslationsPeriodFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: '3 mois'
	String get threeMonths => '3 mois';

	/// fr: '6 mois'
	String get sixMonths => '6 mois';

	/// fr: '1 an'
	String get oneYear => '1 an';

	/// fr: 'Tout'
	String get all => 'Tout';

	late final TranslationsPeriodRangeFr range = TranslationsPeriodRangeFr._(_root);
}

// Path: statistics
class TranslationsStatisticsFr {
	TranslationsStatisticsFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Statistiques'
	String get title => 'Statistiques';

	/// fr: 'Moyenne'
	String get average => 'Moyenne';

	/// fr: 'Aucune donnée sur cette période'
	String get noDataForPeriod => 'Aucune donnée sur cette période';

	late final TranslationsStatisticsConsumptionChartFr consumptionChart = TranslationsStatisticsConsumptionChartFr._(_root);
	late final TranslationsStatisticsExpensesChartFr expensesChart = TranslationsStatisticsExpensesChartFr._(_root);
	late final TranslationsStatisticsPricePerLiterChartFr pricePerLiterChart = TranslationsStatisticsPricePerLiterChartFr._(_root);
	late final TranslationsStatisticsCostPerKmChartFr costPerKmChart = TranslationsStatisticsCostPerKmChartFr._(_root);
	late final TranslationsStatisticsEditFr edit = TranslationsStatisticsEditFr._(_root);
	late final TranslationsStatisticsMonthlyComparisonFr monthlyComparison = TranslationsStatisticsMonthlyComparisonFr._(_root);
	late final TranslationsStatisticsBestWorstFillUpFr bestWorstFillUp = TranslationsStatisticsBestWorstFillUpFr._(_root);
	late final TranslationsStatisticsChartFr chart = TranslationsStatisticsChartFr._(_root);
	late final TranslationsStatisticsStationsRankingFr stationsRanking = TranslationsStatisticsStationsRankingFr._(_root);
	late final TranslationsStatisticsStationsMapFr stationsMap = TranslationsStatisticsStationsMapFr._(_root);

	/// fr: 'Vos statistiques apparaîtront ici dès votre premier plein.'
	String get noFillUp => 'Vos statistiques apparaîtront ici dès votre premier plein.';
}

// Path: global.forms
class TranslationsGlobalFormsFr {
	TranslationsGlobalFormsFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Ce champ est obligatoire'
	String get required => 'Ce champ est obligatoire';

	/// fr: 'Ce champ est invalide'
	String get invalid => 'Ce champ est invalide';

	/// fr: 'Sauvegarder'
	String get save => 'Sauvegarder';

	/// fr: 'Annuler'
	String get cancel => 'Annuler';

	/// fr: 'Enregistrement réussi'
	String get success => 'Enregistrement réussi';

	/// fr: 'Une erreur est survenue'
	String get error => 'Une erreur est survenue';

	/// fr: 'Non spécifié'
	String get notSpecified => 'Non spécifié';
}

// Path: global.date
class TranslationsGlobalDateFr {
	TranslationsGlobalDateFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Date inconnue'
	String get noDate => 'Date inconnue';

	/// fr: 'dd MMMM yyyy'
	String get formatReadable => 'dd MMMM yyyy';

	/// fr: 'MMMM'
	String get monthFormat => 'MMMM';

	/// fr: 'MMM'
	String get monthShortFormat => 'MMM';

	/// fr: 'MMMM yyyy'
	String get monthYearFormat => 'MMMM yyyy';
}

// Path: global.tiles
class TranslationsGlobalTilesFr {
	TranslationsGlobalTilesFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Restaurer les tuiles par défaut'
	String get restoreDefaults => 'Restaurer les tuiles par défaut';

	/// fr: 'Supprimer toutes les tuiles'
	String get deleteAll => 'Supprimer toutes les tuiles';
}

// Path: global.csv
class TranslationsGlobalCsvFr {
	TranslationsGlobalCsvFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Enregistrer le fichier CSV'
	String get saveTitle => 'Enregistrer le fichier CSV';

	/// fr: 'Export annulé'
	String get exportCancelled => 'Export annulé';

	/// fr: 'Aucun fichier sélectionné'
	String get importCancelled => 'Aucun fichier sélectionné';
}

// Path: settings.themes
class TranslationsSettingsThemesFr {
	TranslationsSettingsThemesFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Système'
	String get system => 'Système';

	/// fr: 'Clair'
	String get light => 'Clair';

	/// fr: 'Sombre'
	String get dark => 'Sombre';
}

// Path: settings.data
class TranslationsSettingsDataFr {
	TranslationsSettingsDataFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Données'
	String get title => 'Données';

	/// fr: 'Exporter le profil complet'
	String get exportProfile => 'Exporter le profil complet';

	/// fr: 'Pleins, tuiles et réglages, pour tout retrouver après une réinstallation.'
	String get exportProfileHint => 'Pleins, tuiles et réglages, pour tout retrouver après une réinstallation.';

	/// fr: 'Importer un profil'
	String get importProfile => 'Importer un profil';

	/// fr: 'Remplace toutes les données actuelles.'
	String get importProfileHint => 'Remplace toutes les données actuelles.';

	/// fr: 'Exporter les pleins'
	String get exportFillUps => 'Exporter les pleins';

	/// fr: 'Fichier CSV, lisible dans un tableur.'
	String get exportFillUpsHint => 'Fichier CSV, lisible dans un tableur.';

	/// fr: 'Importer des pleins'
	String get importFillUps => 'Importer des pleins';

	/// fr: 'Ajoute les pleins d'un fichier CSV à ceux de l'app.'
	String get importFillUpsHint => 'Ajoute les pleins d\'un fichier CSV à ceux de l\'app.';

	/// fr: 'Supprimer tous les pleins'
	String get deleteFillUps => 'Supprimer tous les pleins';

	/// fr: 'Garde les tuiles et les réglages.'
	String get deleteFillUpsHint => 'Garde les tuiles et les réglages.';

	/// fr: 'Réinitialiser l'application'
	String get reset => 'Réinitialiser l\'application';

	/// fr: 'Efface les pleins, les tuiles et les réglages.'
	String get resetHint => 'Efface les pleins, les tuiles et les réglages.';

	/// fr: 'Profil du $date, avec $count pleins. Il remplacera vos données actuelles : $current pleins, tuiles et réglages.'
	String importConfirm({required Object date, required Object count, required Object current}) => 'Profil du ${date}, avec ${count} pleins. Il remplacera vos données actuelles : ${current} pleins, tuiles et réglages.';

	/// fr: 'Remplacer'
	String get replace => 'Remplacer';

	/// fr: 'Effacer définitivement tous vos pleins, vos tuiles et vos réglages ? Pensez à exporter votre profil avant.'
	String get resetConfirm => 'Effacer définitivement tous vos pleins, vos tuiles et vos réglages ? Pensez à exporter votre profil avant.';

	/// fr: 'Réinitialiser'
	String get resetAction => 'Réinitialiser';

	/// fr: 'Profil exporté'
	String get profileExported => 'Profil exporté';

	/// fr: 'Profil importé'
	String get profileImported => 'Profil importé';

	/// fr: 'Application réinitialisée'
	String get resetDone => 'Application réinitialisée';

	/// fr: 'Ce fichier n'est pas un profil Asek valide.'
	String get invalidProfile => 'Ce fichier n\'est pas un profil Asek valide.';

	/// fr: 'Ce profil vient d'une version plus récente : mettez l'app à jour.'
	String get newerProfile => 'Ce profil vient d\'une version plus récente : mettez l\'app à jour.';

	late final TranslationsSettingsDataCsvImportFr csvImport = TranslationsSettingsDataCsvImportFr._(_root);
}

// Path: settings.privacy
class TranslationsSettingsPrivacyFr {
	TranslationsSettingsPrivacyFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Confidentialité'
	String get section => 'Confidentialité';

	/// fr: 'Politique de confidentialité'
	String get title => 'Politique de confidentialité';

	/// fr: 'Ce que l'app fait de vos données.'
	String get hint => 'Ce que l\'app fait de vos données.';

	/// fr: 'Dernière mise à jour : 24 décembre 2026'
	String get updated => 'Dernière mise à jour : 24 décembre 2026';

	List<dynamic> get sections => [
		TranslationsSettingsPrivacy$sections$0i0$Fr._(_root),
		TranslationsSettingsPrivacy$sections$0i1$Fr._(_root),
		TranslationsSettingsPrivacy$sections$0i2$Fr._(_root),
		TranslationsSettingsPrivacy$sections$0i3$Fr._(_root),
		TranslationsSettingsPrivacy$sections$0i4$Fr._(_root),
		TranslationsSettingsPrivacy$sections$0i5$Fr._(_root),
		TranslationsSettingsPrivacy$sections$0i6$Fr._(_root),
		TranslationsSettingsPrivacy$sections$0i7$Fr._(_root),
		TranslationsSettingsPrivacy$sections$0i8$Fr._(_root),
	];
}

// Path: consumption.place
class TranslationsConsumptionPlaceFr {
	TranslationsConsumptionPlaceFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Lieu'
	String get label => 'Lieu';

	/// fr: 'Utiliser ma position actuelle'
	String get utiliserMaPositionActuelle => 'Utiliser ma position actuelle';

	/// fr: 'Adresse ou ville'
	String get hint => 'Adresse ou ville';

	/// fr: 'Position indisponible, vous pouvez saisir l'adresse.'
	String get unavailable => 'Position indisponible, vous pouvez saisir l\'adresse.';

	/// fr: 'Adresse introuvable : elle sera enregistrée telle quelle.'
	String get notFound => 'Adresse introuvable : elle sera enregistrée telle quelle.';

	late final TranslationsConsumptionPlacePermissionFr permission = TranslationsConsumptionPlacePermissionFr._(_root);
}

// Path: consumption.form
class TranslationsConsumptionFormFr {
	TranslationsConsumptionFormFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Nouveau plein'
	String get newTitle => 'Nouveau plein';

	/// fr: 'Modifier le plein'
	String get editTitle => 'Modifier le plein';

	/// fr: 'Fermer'
	String get close => 'Fermer';

	/// fr: 'Carburant'
	String get fuel => 'Carburant';

	/// fr: 'Trajet'
	String get trip => 'Trajet';

	/// fr: 'Calculé'
	String get computed => 'Calculé';

	/// fr: 'Le réservoir n'a pas été rempli jusqu'en haut'
	String get partialHint => 'Le réservoir n\'a pas été rempli jusqu\'en haut';

	/// fr: 'La consommation sera calculée au prochain plein complet.'
	String get partialPending => 'La consommation sera calculée au prochain plein complet.';

	/// fr: 'Pleins partiels précédents compris'
	String get partialIncluded => 'Pleins partiels précédents compris';

	/// fr: 'Relevé précédent : $value'
	String previousMileage({required Object value}) => 'Relevé précédent : ${value}';

	/// fr: 'Supprimer le plein du $date ?'
	String deleteConfirm({required Object date}) => 'Supprimer le plein du ${date} ?';

	/// fr: 'Fermer sans enregistrer vos modifications ?'
	String get discardConfirm => 'Fermer sans enregistrer vos modifications ?';

	/// fr: 'Ne pas enregistrer'
	String get discard => 'Ne pas enregistrer';

	/// fr: 'Le plein n'a pas pu être enregistré. Vos saisies sont toujours là : réessayez.'
	String get saveError => 'Le plein n\'a pas pu être enregistré. Vos saisies sont toujours là : réessayez.';
}

// Path: dashboard.edit
class TranslationsDashboardEditFr {
	TranslationsDashboardEditFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Modifier le tableau de bord'
	String get title => 'Modifier le tableau de bord';

	/// fr: 'Période des métriques'
	String get period => 'Période des métriques';

	/// fr: 'Terminer'
	String get done => 'Terminer';

	/// fr: 'Supprimer toutes les tuiles du tableau de bord ? Vous pourrez les rajouter ou restaurer les tuiles par défaut.'
	String get deleteAllConfirm => 'Supprimer toutes les tuiles du tableau de bord ? Vous pourrez les rajouter ou restaurer les tuiles par défaut.';

	/// fr: 'Cartes affichées'
	String get cards => 'Cartes affichées';

	/// fr: 'Faites glisser une carte pour la déplacer.'
	String get cardsHint => 'Faites glisser une carte pour la déplacer.';

	/// fr: 'Cartes à ajouter'
	String get available => 'Cartes à ajouter';

	/// fr: 'Toutes les cartes sont affichées.'
	String get allAdded => 'Toutes les cartes sont affichées.';

	/// fr: 'Aucune carte affichée'
	String get empty => 'Aucune carte affichée';

	/// fr: 'Ajouter la carte'
	String get add => 'Ajouter la carte';

	/// fr: 'Retirer la carte'
	String get remove => 'Retirer la carte';

	/// fr: 'Étendre à deux colonnes'
	String get expand => 'Étendre à deux colonnes';

	/// fr: 'Réduire à une colonne'
	String get shrink => 'Réduire à une colonne';
}

// Path: dashboard.welcome
class TranslationsDashboardWelcomeFr {
	TranslationsDashboardWelcomeFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Bienvenue !'
	String get title => 'Bienvenue !';

	/// fr: 'Notez chaque plein, l'app calcule le reste.'
	String get text => 'Notez chaque plein, l\'app calcule le reste.';

	/// fr: 'Votre consommation, plein après plein'
	String get consumption => 'Votre consommation, plein après plein';

	/// fr: 'Ce que vous coûte vraiment chaque kilomètre'
	String get costs => 'Ce que vous coûte vraiment chaque kilomètre';

	/// fr: 'Vos pleins restent sur votre téléphone, sans compte'
	String get privacy => 'Vos pleins restent sur votre téléphone, sans compte';

	/// fr: 'Ajouter mon premier plein'
	String get addFirst => 'Ajouter mon premier plein';

	/// fr: 'J'ai déjà un profil exporté'
	String get importProfile => 'J\'ai déjà un profil exporté';
}

// Path: history.messages
class TranslationsHistoryMessagesFr {
	TranslationsHistoryMessagesFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Plein modifié'
	String get updated => 'Plein modifié';

	/// fr: 'Plein supprimé'
	String get deleted => 'Plein supprimé';

	/// fr: 'Tous les pleins ont été supprimés'
	String get deletedAll => 'Tous les pleins ont été supprimés';

	/// fr: 'Export CSV terminé'
	String get exported => 'Export CSV terminé';

	/// fr: 'Le plein n'a pas pu être supprimé.'
	String get deleteError => 'Le plein n\'a pas pu être supprimé.';
}

// Path: history.filters
class TranslationsHistoryFiltersFr {
	TranslationsHistoryFiltersFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Filtrer'
	String get title => 'Filtrer';

	/// fr: 'Toutes les dates'
	String get allDates => 'Toutes les dates';

	/// fr: 'Station'
	String get station => 'Station';

	/// fr: 'Afficher les $count stations'
	String showAllStations({required Object count}) => 'Afficher les ${count} stations';

	/// fr: 'Réinitialiser'
	String get reset => 'Réinitialiser';

	/// fr: 'Afficher les résultats ($count)'
	String apply({required Object count}) => 'Afficher les résultats (${count})';

	/// fr: 'Résultats : $count sur $total'
	String results({required Object count, required Object total}) => 'Résultats : ${count} sur ${total}';

	/// fr: 'Aucun plein ne correspond aux filtres'
	String get noResults => 'Aucun plein ne correspond aux filtres';
}

// Path: history.calendar
class TranslationsHistoryCalendarFr {
	TranslationsHistoryCalendarFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Vue calendrier'
	String get show => 'Vue calendrier';

	/// fr: 'Vue liste'
	String get showList => 'Vue liste';

	/// fr: 'Aucun plein ce mois-ci'
	String get empty => 'Aucun plein ce mois-ci';
}

// Path: period.range
class TranslationsPeriodRangeFr {
	TranslationsPeriodRangeFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'sur 3 mois'
	String get threeMonths => 'sur 3 mois';

	/// fr: 'sur 6 mois'
	String get sixMonths => 'sur 6 mois';

	/// fr: 'sur 1 an'
	String get oneYear => 'sur 1 an';

	/// fr: 'depuis le début'
	String get all => 'depuis le début';
}

// Path: statistics.consumptionChart
class TranslationsStatisticsConsumptionChartFr {
	TranslationsStatisticsConsumptionChartFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Consommation (L/100km)'
	String get title => 'Consommation (L/100km)';

	/// fr: 'Plein'
	String get fillUp => 'Plein';

	/// fr: 'Moyenne sur $count pleins'
	String movingAverage({required Object count}) => 'Moyenne sur ${count} pleins';
}

// Path: statistics.expensesChart
class TranslationsStatisticsExpensesChartFr {
	TranslationsStatisticsExpensesChartFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Dépenses mensuelles'
	String get title => 'Dépenses mensuelles';
}

// Path: statistics.pricePerLiterChart
class TranslationsStatisticsPricePerLiterChartFr {
	TranslationsStatisticsPricePerLiterChartFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Prix du litre'
	String get title => 'Prix du litre';
}

// Path: statistics.costPerKmChart
class TranslationsStatisticsCostPerKmChartFr {
	TranslationsStatisticsCostPerKmChartFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Coût par km'
	String get title => 'Coût par km';
}

// Path: statistics.edit
class TranslationsStatisticsEditFr {
	TranslationsStatisticsEditFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Modifier les statistiques'
	String get title => 'Modifier les statistiques';

	/// fr: 'Faites glisser une tuile pour la déplacer.'
	String get hint => 'Faites glisser une tuile pour la déplacer.';

	/// fr: 'Supprimer toutes les tuiles de la page, y compris vos graphiques ? Vous pourrez restaurer les tuiles par défaut.'
	String get deleteAllConfirm => 'Supprimer toutes les tuiles de la page, y compris vos graphiques ? Vous pourrez restaurer les tuiles par défaut.';

	/// fr: 'Terminer'
	String get done => 'Terminer';
}

// Path: statistics.monthlyComparison
class TranslationsStatisticsMonthlyComparisonFr {
	TranslationsStatisticsMonthlyComparisonFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Comparaison mensuelle'
	String get title => 'Comparaison mensuelle';

	/// fr: 'Dépenses du dernier mois terminé, comparées à l'année précédente'
	String get subtitle => 'Dépenses du dernier mois terminé, comparées à l\'année précédente';

	/// fr: 'Pas encore de comparaison : aucune dépense sur l'un des deux mois'
	String get notEnoughData => 'Pas encore de comparaison : aucune dépense sur l\'un des deux mois';
}

// Path: statistics.bestWorstFillUp
class TranslationsStatisticsBestWorstFillUpFr {
	TranslationsStatisticsBestWorstFillUpFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Meilleur et pire plein'
	String get title => 'Meilleur et pire plein';

	/// fr: 'Meilleur'
	String get best => 'Meilleur';

	/// fr: 'Pire'
	String get worst => 'Pire';

	/// fr: 'Il faut au moins deux pleins sur cette période'
	String get notEnoughData => 'Il faut au moins deux pleins sur cette période';
}

// Path: statistics.chart
class TranslationsStatisticsChartFr {
	TranslationsStatisticsChartFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Ajouter un graphique'
	String get add => 'Ajouter un graphique';

	/// fr: 'Nouveau graphique'
	String get newTitle => 'Nouveau graphique';

	/// fr: 'Modifier le graphique'
	String get editTitle => 'Modifier le graphique';

	/// fr: 'Aperçu'
	String get preview => 'Aperçu';

	/// fr: 'Titre'
	String get title => 'Titre';

	/// fr: 'Ex. : Prix du litre'
	String get titleHint => 'Ex. : Prix du litre';

	/// fr: 'Type'
	String get type => 'Type';

	late final TranslationsStatisticsChartKindFr kind = TranslationsStatisticsChartKindFr._(_root);

	/// fr: 'Données'
	String get data => 'Données';

	/// fr: 'Ajouter une donnée'
	String get addSeries => 'Ajouter une donnée';

	/// fr: 'Retirer cette donnée'
	String get removeSeries => 'Retirer cette donnée';

	/// fr: 'Donnée'
	String get metric => 'Donnée';

	/// fr: 'Regroupement'
	String get aggregation => 'Regroupement';

	/// fr: 'Moyenne mobile'
	String get movingAverage => 'Moyenne mobile';

	/// fr: 'Aucune'
	String get movingAverageNone => 'Aucune';

	/// fr: 'Sur $count pleins'
	String movingAverageCount({required Object count}) => 'Sur ${count} pleins';

	/// fr: 'Style'
	String get style => 'Style';

	late final TranslationsStatisticsChartStylesFr styles = TranslationsStatisticsChartStylesFr._(_root);

	/// fr: 'Couleur'
	String get color => 'Couleur';

	/// fr: 'Options'
	String get options => 'Options';

	/// fr: 'Ligne de moyenne'
	String get averageLine => 'Ligne de moyenne';

	/// fr: 'Axe vertical à partir de 0'
	String get yFromZero => 'Axe vertical à partir de 0';

	/// fr: 'Courbe de tendance'
	String get trend => 'Courbe de tendance';

	/// fr: 'Échelle séparée (axe de droite)'
	String get separateScale => 'Échelle séparée (axe de droite)';

	/// fr: 'Unité différente de la première donnée'
	String get separateScaleForced => 'Unité différente de la première donnée';

	/// fr: 'Nom de l'axe de gauche'
	String get leftAxisName => 'Nom de l\'axe de gauche';

	/// fr: 'Nom de l'axe de droite'
	String get rightAxisName => 'Nom de l\'axe de droite';

	/// fr: 'Facultatif : vide, le nom est automatique'
	String get axisNameHelper => 'Facultatif : vide, le nom est automatique';

	/// fr: 'Tendance : $value / mois'
	String trendLegend({required Object value}) => 'Tendance : ${value} / mois';

	/// fr: 'Enregistrer'
	String get save => 'Enregistrer';

	/// fr: 'Modifier'
	String get edit => 'Modifier';

	/// fr: 'Supprimer le graphique « $title » ?'
	String deleteConfirm({required Object title}) => 'Supprimer le graphique « ${title} » ?';

	/// fr: 'Aucune tuile'
	String get noCharts => 'Aucune tuile';

	late final TranslationsStatisticsChartMetricsFr metrics = TranslationsStatisticsChartMetricsFr._(_root);
	late final TranslationsStatisticsChartAggregationsFr aggregations = TranslationsStatisticsChartAggregationsFr._(_root);
	late final TranslationsStatisticsChartSeriesLabelFr seriesLabel = TranslationsStatisticsChartSeriesLabelFr._(_root);
}

// Path: statistics.stationsRanking
class TranslationsStatisticsStationsRankingFr {
	TranslationsStatisticsStationsRankingFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Stations les moins chères'
	String get title => 'Stations les moins chères';

	/// fr: 'Il faut au moins deux stations localisées avec un prix sur cette période'
	String get notEnoughData => 'Il faut au moins deux stations localisées avec un prix sur cette période';

	/// fr: 'Tout afficher ($count)'
	String showAll({required Object count}) => 'Tout afficher (${count})';

	/// fr: 'Réduire'
	String get showLess => 'Réduire';

	/// fr: '(one) {$n plein} (other) {$n pleins}'
	String fillUps({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n,
		one: '${n} plein',
		other: '${n} pleins',
	);
}

// Path: statistics.stationsMap
class TranslationsStatisticsStationsMapFr {
	TranslationsStatisticsStationsMapFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Carte des lieux de pleins'
	String get title => 'Carte des lieux de pleins';

	/// fr: 'Aucun plein localisé sur cette période'
	String get empty => 'Aucun plein localisé sur cette période';

	/// fr: 'Impossible de charger la carte hors connexion'
	String get offline => 'Impossible de charger la carte hors connexion';

	/// fr: 'Hors connexion : carte incomplète'
	String get partiallyOffline => 'Hors connexion : carte incomplète';

	/// fr: 'La carte est indisponible pour le moment'
	String get unavailable => 'La carte est indisponible pour le moment';

	/// fr: 'Réessayer'
	String get retry => 'Réessayer';

	/// fr: 'Ouvrir la carte en plein écran'
	String get open => 'Ouvrir la carte en plein écran';

	/// fr: 'Prix moyen'
	String get averagePrice => 'Prix moyen';

	/// fr: 'Dernier plein'
	String get lastFillUp => 'Dernier plein';
}

// Path: settings.data.csvImport
class TranslationsSettingsDataCsvImportFr {
	TranslationsSettingsDataCsvImportFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Pleins importés : $added'
	String added({required Object added}) => 'Pleins importés : ${added}';

	/// fr: 'Pleins importés : $added. Déjà présents, ignorés : $skipped.'
	String addedAndSkipped({required Object added, required Object skipped}) => 'Pleins importés : ${added}. Déjà présents, ignorés : ${skipped}.';

	/// fr: 'Tous les pleins de ce fichier sont déjà dans l'app.'
	String get nothingNew => 'Tous les pleins de ce fichier sont déjà dans l\'app.';

	/// fr: 'Ce fichier ne contient aucun plein.'
	String get noFillUp => 'Ce fichier ne contient aucun plein.';

	/// fr: 'Ce fichier n'est pas un export de pleins Asek, ou ses colonnes ont changé. Rien n'a été importé.'
	String get invalidFile => 'Ce fichier n\'est pas un export de pleins Asek, ou ses colonnes ont changé. Rien n\'a été importé.';

	/// fr: 'Ligne $line illisible : « $value ». Rien n'a été importé.'
	String invalidLine({required Object line, required Object value}) => 'Ligne ${line} illisible : « ${value} ». Rien n\'a été importé.';
}

// Path: settings.privacy.sections.0
class TranslationsSettingsPrivacy$sections$0i0$Fr {
	TranslationsSettingsPrivacy$sections$0i0$Fr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Vos données restent sur votre téléphone'
	String get title => 'Vos données restent sur votre téléphone';

	/// fr: 'Vos pleins (date, prix, volume, distance, kilométrage, lieu) et vos réglages sont enregistrés sur votre téléphone. Asek n'a ni compte, ni publicité, ni outil de mesure d'audience. L'app n'envoie pas vos données au développeur, qui n'a pas de serveur pour les recevoir.'
	String get text => 'Vos pleins (date, prix, volume, distance, kilométrage, lieu) et vos réglages sont enregistrés sur votre téléphone. Asek n\'a ni compte, ni publicité, ni outil de mesure d\'audience. L\'app n\'envoie pas vos données au développeur, qui n\'a pas de serveur pour les recevoir.';
}

// Path: settings.privacy.sections.1
class TranslationsSettingsPrivacy$sections$0i1$Fr {
	TranslationsSettingsPrivacy$sections$0i1$Fr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Votre position'
	String get title => 'Votre position';

	/// fr: 'La position est facultative : vous pouvez saisir l'adresse vous-même ou laisser le lieu vide. Si vous l'autorisez, elle est lue uniquement quand le formulaire d'un plein est ouvert, pour remplir son lieu, jamais en arrière-plan. Vous pouvez retirer cette autorisation dans les réglages d'Android.'
	String get text => 'La position est facultative : vous pouvez saisir l\'adresse vous-même ou laisser le lieu vide. Si vous l\'autorisez, elle est lue uniquement quand le formulaire d\'un plein est ouvert, pour remplir son lieu, jamais en arrière-plan. Vous pouvez retirer cette autorisation dans les réglages d\'Android.';
}

// Path: settings.privacy.sections.2
class TranslationsSettingsPrivacy$sections$0i2$Fr {
	TranslationsSettingsPrivacy$sections$0i2$Fr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'La recherche d'adresse'
	String get title => 'La recherche d\'adresse';

	/// fr: 'Pour trouver une adresse à partir d'une position, ou l'inverse, l'app envoie cette position ou cette adresse au service d'adresses d'Android, en général fourni par Google, qui la traite selon ses propres règles de confidentialité.'
	String get text => 'Pour trouver une adresse à partir d\'une position, ou l\'inverse, l\'app envoie cette position ou cette adresse au service d\'adresses d\'Android, en général fourni par Google, qui la traite selon ses propres règles de confidentialité.';
}

// Path: settings.privacy.sections.3
class TranslationsSettingsPrivacy$sections$0i3$Fr {
	TranslationsSettingsPrivacy$sections$0i3$Fr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'La carte'
	String get title => 'La carte';

	/// fr: 'La carte des lieux de pleins est téléchargée depuis les serveurs d'OpenStreetMap. Comme pour tout site web, ils reçoivent votre adresse IP, le nom de l'app et les zones de carte affichées, mais pas la liste de vos pleins. Leur politique : https://osmfoundation.org/wiki/Privacy_Policy'
	String get text => 'La carte des lieux de pleins est téléchargée depuis les serveurs d\'OpenStreetMap. Comme pour tout site web, ils reçoivent votre adresse IP, le nom de l\'app et les zones de carte affichées, mais pas la liste de vos pleins. Leur politique : https://osmfoundation.org/wiki/Privacy_Policy';
}

// Path: settings.privacy.sections.4
class TranslationsSettingsPrivacy$sections$0i4$Fr {
	TranslationsSettingsPrivacy$sections$0i4$Fr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Exports et sauvegardes'
	String get title => 'Exports et sauvegardes';

	/// fr: 'Les fichiers que vous exportez sont enregistrés à l'endroit que vous choisissez. Ils ne sont pas chiffrés et contiennent les lieux de vos pleins : partagez-les avec prudence. Si la sauvegarde d'Android est activée sur votre téléphone, elle peut copier les données de l'app dans votre compte Google.'
	String get text => 'Les fichiers que vous exportez sont enregistrés à l\'endroit que vous choisissez. Ils ne sont pas chiffrés et contiennent les lieux de vos pleins : partagez-les avec prudence. Si la sauvegarde d\'Android est activée sur votre téléphone, elle peut copier les données de l\'app dans votre compte Google.';
}

// Path: settings.privacy.sections.5
class TranslationsSettingsPrivacy$sections$0i5$Fr {
	TranslationsSettingsPrivacy$sections$0i5$Fr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Durée de conservation et suppression'
	String get title => 'Durée de conservation et suppression';

	/// fr: 'Vos données sont gardées jusqu'à ce que vous les supprimiez : un plein depuis l'historique, ou tout depuis Paramètres > Données. Désinstaller l'app les efface aussi du téléphone. Les fichiers exportés et les sauvegardes d'Android sont à supprimer séparément.'
	String get text => 'Vos données sont gardées jusqu\'à ce que vous les supprimiez : un plein depuis l\'historique, ou tout depuis Paramètres > Données. Désinstaller l\'app les efface aussi du téléphone. Les fichiers exportés et les sauvegardes d\'Android sont à supprimer séparément.';
}

// Path: settings.privacy.sections.6
class TranslationsSettingsPrivacy$sections$0i6$Fr {
	TranslationsSettingsPrivacy$sections$0i6$Fr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Sécurité'
	String get title => 'Sécurité';

	/// fr: 'Les données sont enregistrées dans l'espace privé de l'app, auquel les autres apps n'ont pas accès. La carte est téléchargée par une connexion chiffrée (HTTPS).'
	String get text => 'Les données sont enregistrées dans l\'espace privé de l\'app, auquel les autres apps n\'ont pas accès. La carte est téléchargée par une connexion chiffrée (HTTPS).';
}

// Path: settings.privacy.sections.7
class TranslationsSettingsPrivacy$sections$0i7$Fr {
	TranslationsSettingsPrivacy$sections$0i7$Fr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Google Play'
	String get title => 'Google Play';

	/// fr: 'Si vous installez l'app depuis Google Play, Google peut fournir au développeur des statistiques et des rapports de plantage qui ne vous identifient pas, selon les réglages de votre téléphone.'
	String get text => 'Si vous installez l\'app depuis Google Play, Google peut fournir au développeur des statistiques et des rapports de plantage qui ne vous identifient pas, selon les réglages de votre téléphone.';
}

// Path: settings.privacy.sections.8
class TranslationsSettingsPrivacy$sections$0i8$Fr {
	TranslationsSettingsPrivacy$sections$0i8$Fr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Contact et modifications'
	String get title => 'Contact et modifications';

	/// fr: 'Le développeur d'Asek est Timothee-VIARD sur GitHub. Pour une question sur vos données : https://github.com/Timothee-VIARD/StatisFuel/issues Cette page est publique : n'y écrivez pas d'informations personnelles. Si cette politique change, la nouvelle version et sa date seront affichées ici.'
	String get text => 'Le développeur d\'Asek est Timothee-VIARD sur GitHub. Pour une question sur vos données : https://github.com/Timothee-VIARD/StatisFuel/issues\nCette page est publique : n\'y écrivez pas d\'informations personnelles. Si cette politique change, la nouvelle version et sa date seront affichées ici.';
}

// Path: consumption.place.permission
class TranslationsConsumptionPlacePermissionFr {
	TranslationsConsumptionPlacePermissionFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Utiliser votre position ?'
	String get title => 'Utiliser votre position ?';

	/// fr: 'Votre position sert à remplir le lieu du plein et à le placer sur la carte. Elle est lue seulement quand vous ajoutez ou modifiez un plein, et enregistrée sur votre téléphone. Le service d'adresses d'Android la reçoit pour trouver l'adresse. Une fois l'accès autorisé, le lieu se remplira tout seul à chaque nouveau plein.'
	String get text => 'Votre position sert à remplir le lieu du plein et à le placer sur la carte. Elle est lue seulement quand vous ajoutez ou modifiez un plein, et enregistrée sur votre téléphone. Le service d\'adresses d\'Android la reçoit pour trouver l\'adresse.\n\nUne fois l\'accès autorisé, le lieu se remplira tout seul à chaque nouveau plein.';

	/// fr: 'Continuer'
	String get accept => 'Continuer';

	/// fr: 'Pas maintenant'
	String get refuse => 'Pas maintenant';
}

// Path: statistics.chart.kind
class TranslationsStatisticsChartKindFr {
	TranslationsStatisticsChartKindFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Courbe'
	String get line => 'Courbe';

	/// fr: 'Barres'
	String get bar => 'Barres';
}

// Path: statistics.chart.styles
class TranslationsStatisticsChartStylesFr {
	TranslationsStatisticsChartStylesFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Principal'
	String get main => 'Principal';

	/// fr: 'Discret'
	String get light => 'Discret';
}

// Path: statistics.chart.metrics
class TranslationsStatisticsChartMetricsFr {
	TranslationsStatisticsChartMetricsFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Consommation'
	String get litersPer100km => 'Consommation';

	/// fr: 'Coût par km'
	String get costPerKm => 'Coût par km';

	/// fr: 'Prix du litre'
	String get pricePerLiter => 'Prix du litre';

	/// fr: 'Dépense'
	String get totalPrice => 'Dépense';

	/// fr: 'Volume'
	String get liters => 'Volume';

	/// fr: 'Distance'
	String get distance => 'Distance';

	/// fr: 'Nombre de pleins'
	String get fillUps => 'Nombre de pleins';
}

// Path: statistics.chart.aggregations
class TranslationsStatisticsChartAggregationsFr {
	TranslationsStatisticsChartAggregationsFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: 'Par plein'
	String get perFillUp => 'Par plein';

	/// fr: 'Total par mois'
	String get monthlySum => 'Total par mois';

	/// fr: 'Moyenne par mois'
	String get monthlyAverage => 'Moyenne par mois';
}

// Path: statistics.chart.seriesLabel
class TranslationsStatisticsChartSeriesLabelFr {
	TranslationsStatisticsChartSeriesLabelFr._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// fr: '$metric (moy. $count pleins)'
	String movingAverage({required Object metric, required Object count}) => '${metric} (moy. ${count} pleins)';

	/// fr: '$metric (total/mois)'
	String monthlySum({required Object metric}) => '${metric} (total/mois)';

	/// fr: '$metric (moy./mois)'
	String monthlyAverage({required Object metric}) => '${metric} (moy./mois)';
}

/// The flat map containing all translations for locale <fr>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'app_title' => 'Asek',
			'global.loading' => 'Chargement...',
			'global.forms.required' => 'Ce champ est obligatoire',
			'global.forms.invalid' => 'Ce champ est invalide',
			'global.forms.save' => 'Sauvegarder',
			'global.forms.cancel' => 'Annuler',
			'global.forms.success' => 'Enregistrement réussi',
			'global.forms.error' => 'Une erreur est survenue',
			'global.forms.notSpecified' => 'Non spécifié',
			'global.date.noDate' => 'Date inconnue',
			'global.date.formatReadable' => 'dd MMMM yyyy',
			'global.date.monthFormat' => 'MMMM',
			'global.date.monthShortFormat' => 'MMM',
			'global.date.monthYearFormat' => 'MMMM yyyy',
			'global.tiles.restoreDefaults' => 'Restaurer les tuiles par défaut',
			'global.tiles.deleteAll' => 'Supprimer toutes les tuiles',
			'global.confirm' => 'Confirmer',
			'global.delete' => 'Supprimer',
			'global.deleteAll' => 'Tout supprimer',
			'global.yes' => 'Oui',
			'global.no' => 'Non',
			'global.csv.saveTitle' => 'Enregistrer le fichier CSV',
			'global.csv.exportCancelled' => 'Export annulé',
			'global.csv.importCancelled' => 'Aucun fichier sélectionné',
			'global.loadError' => 'Impossible de lire vos pleins.',
			'global.retry' => 'Réessayer',
			'settings.title' => 'Paramètres',
			'settings.appearance' => 'Apparence',
			'settings.changeTheme' => 'Changer le thème',
			'settings.themes.system' => 'Système',
			'settings.themes.light' => 'Clair',
			'settings.themes.dark' => 'Sombre',
			'settings.region' => 'Langue et région',
			'settings.language' => 'Langue',
			'settings.dateFormat' => 'Format de la date',
			'settings.currency' => 'Devise',
			'settings.automatic' => 'Automatique',
			'settings.automaticValue' => ({required Object value}) => 'Automatique (${value})',
			'settings.languageHint' => 'Automatique : langue du téléphone.',
			'settings.dateFormatHint' => 'Automatique : suit la langue.',
			'settings.currencyHint' => 'Automatique : suit la région du téléphone. Les montants déjà saisis ne sont pas convertis.',
			'settings.data.title' => 'Données',
			'settings.data.exportProfile' => 'Exporter le profil complet',
			'settings.data.exportProfileHint' => 'Pleins, tuiles et réglages, pour tout retrouver après une réinstallation.',
			'settings.data.importProfile' => 'Importer un profil',
			'settings.data.importProfileHint' => 'Remplace toutes les données actuelles.',
			'settings.data.exportFillUps' => 'Exporter les pleins',
			'settings.data.exportFillUpsHint' => 'Fichier CSV, lisible dans un tableur.',
			'settings.data.importFillUps' => 'Importer des pleins',
			'settings.data.importFillUpsHint' => 'Ajoute les pleins d\'un fichier CSV à ceux de l\'app.',
			'settings.data.deleteFillUps' => 'Supprimer tous les pleins',
			'settings.data.deleteFillUpsHint' => 'Garde les tuiles et les réglages.',
			'settings.data.reset' => 'Réinitialiser l\'application',
			'settings.data.resetHint' => 'Efface les pleins, les tuiles et les réglages.',
			'settings.data.importConfirm' => ({required Object date, required Object count, required Object current}) => 'Profil du ${date}, avec ${count} pleins. Il remplacera vos données actuelles : ${current} pleins, tuiles et réglages.',
			'settings.data.replace' => 'Remplacer',
			'settings.data.resetConfirm' => 'Effacer définitivement tous vos pleins, vos tuiles et vos réglages ? Pensez à exporter votre profil avant.',
			'settings.data.resetAction' => 'Réinitialiser',
			'settings.data.profileExported' => 'Profil exporté',
			'settings.data.profileImported' => 'Profil importé',
			'settings.data.resetDone' => 'Application réinitialisée',
			'settings.data.invalidProfile' => 'Ce fichier n\'est pas un profil Asek valide.',
			'settings.data.newerProfile' => 'Ce profil vient d\'une version plus récente : mettez l\'app à jour.',
			'settings.data.csvImport.added' => ({required Object added}) => 'Pleins importés : ${added}',
			'settings.data.csvImport.addedAndSkipped' => ({required Object added, required Object skipped}) => 'Pleins importés : ${added}. Déjà présents, ignorés : ${skipped}.',
			'settings.data.csvImport.nothingNew' => 'Tous les pleins de ce fichier sont déjà dans l\'app.',
			'settings.data.csvImport.noFillUp' => 'Ce fichier ne contient aucun plein.',
			'settings.data.csvImport.invalidFile' => 'Ce fichier n\'est pas un export de pleins Asek, ou ses colonnes ont changé. Rien n\'a été importé.',
			'settings.data.csvImport.invalidLine' => ({required Object line, required Object value}) => 'Ligne ${line} illisible : « ${value} ». Rien n\'a été importé.',
			'settings.privacy.section' => 'Confidentialité',
			'settings.privacy.title' => 'Politique de confidentialité',
			'settings.privacy.hint' => 'Ce que l\'app fait de vos données.',
			'settings.privacy.updated' => 'Dernière mise à jour : 24 décembre 2026',
			'settings.privacy.sections.0.title' => 'Vos données restent sur votre téléphone',
			'settings.privacy.sections.0.text' => 'Vos pleins (date, prix, volume, distance, kilométrage, lieu) et vos réglages sont enregistrés sur votre téléphone. Asek n\'a ni compte, ni publicité, ni outil de mesure d\'audience. L\'app n\'envoie pas vos données au développeur, qui n\'a pas de serveur pour les recevoir.',
			'settings.privacy.sections.1.title' => 'Votre position',
			'settings.privacy.sections.1.text' => 'La position est facultative : vous pouvez saisir l\'adresse vous-même ou laisser le lieu vide. Si vous l\'autorisez, elle est lue uniquement quand le formulaire d\'un plein est ouvert, pour remplir son lieu, jamais en arrière-plan. Vous pouvez retirer cette autorisation dans les réglages d\'Android.',
			'settings.privacy.sections.2.title' => 'La recherche d\'adresse',
			'settings.privacy.sections.2.text' => 'Pour trouver une adresse à partir d\'une position, ou l\'inverse, l\'app envoie cette position ou cette adresse au service d\'adresses d\'Android, en général fourni par Google, qui la traite selon ses propres règles de confidentialité.',
			'settings.privacy.sections.3.title' => 'La carte',
			'settings.privacy.sections.3.text' => 'La carte des lieux de pleins est téléchargée depuis les serveurs d\'OpenStreetMap. Comme pour tout site web, ils reçoivent votre adresse IP, le nom de l\'app et les zones de carte affichées, mais pas la liste de vos pleins. Leur politique : https://osmfoundation.org/wiki/Privacy_Policy',
			'settings.privacy.sections.4.title' => 'Exports et sauvegardes',
			'settings.privacy.sections.4.text' => 'Les fichiers que vous exportez sont enregistrés à l\'endroit que vous choisissez. Ils ne sont pas chiffrés et contiennent les lieux de vos pleins : partagez-les avec prudence. Si la sauvegarde d\'Android est activée sur votre téléphone, elle peut copier les données de l\'app dans votre compte Google.',
			'settings.privacy.sections.5.title' => 'Durée de conservation et suppression',
			'settings.privacy.sections.5.text' => 'Vos données sont gardées jusqu\'à ce que vous les supprimiez : un plein depuis l\'historique, ou tout depuis Paramètres > Données. Désinstaller l\'app les efface aussi du téléphone. Les fichiers exportés et les sauvegardes d\'Android sont à supprimer séparément.',
			'settings.privacy.sections.6.title' => 'Sécurité',
			'settings.privacy.sections.6.text' => 'Les données sont enregistrées dans l\'espace privé de l\'app, auquel les autres apps n\'ont pas accès. La carte est téléchargée par une connexion chiffrée (HTTPS).',
			'settings.privacy.sections.7.title' => 'Google Play',
			'settings.privacy.sections.7.text' => 'Si vous installez l\'app depuis Google Play, Google peut fournir au développeur des statistiques et des rapports de plantage qui ne vous identifient pas, selon les réglages de votre téléphone.',
			'settings.privacy.sections.8.title' => 'Contact et modifications',
			'settings.privacy.sections.8.text' => 'Le développeur d\'Asek est Timothee-VIARD sur GitHub. Pour une question sur vos données : https://github.com/Timothee-VIARD/StatisFuel/issues\nCette page est publique : n\'y écrivez pas d\'informations personnelles. Si cette politique change, la nouvelle version et sa date seront affichées ici.',
			'unit.distance' => 'km',
			'unit.volume' => 'L',
			'unit.litersPer100km' => 'L/100km',
			'unit.fillUps' => 'pleins',
			'consumption.warningDeleteAll' => 'Êtes-vous sûr de vouloir supprimer toutes les consommations ?',
			'consumption.noData' => 'Vos pleins apparaîtront ici.',
			'consumption.totalPrice' => 'Prix total',
			'consumption.volume' => 'Volume',
			'consumption.liters' => 'Litres',
			'consumption.distance' => 'Distance',
			'consumption.mileage' => 'Kilométrage',
			'consumption.pricePerLiter' => 'Prix/Litre',
			'consumption.modify' => 'Modifier',
			'consumption.place.label' => 'Lieu',
			'consumption.place.utiliserMaPositionActuelle' => 'Utiliser ma position actuelle',
			'consumption.place.hint' => 'Adresse ou ville',
			'consumption.place.unavailable' => 'Position indisponible, vous pouvez saisir l\'adresse.',
			'consumption.place.notFound' => 'Adresse introuvable : elle sera enregistrée telle quelle.',
			'consumption.place.permission.title' => 'Utiliser votre position ?',
			'consumption.place.permission.text' => 'Votre position sert à remplir le lieu du plein et à le placer sur la carte. Elle est lue seulement quand vous ajoutez ou modifiez un plein, et enregistrée sur votre téléphone. Le service d\'adresses d\'Android la reçoit pour trouver l\'adresse.\n\nUne fois l\'accès autorisé, le lieu se remplira tout seul à chaque nouveau plein.',
			'consumption.place.permission.accept' => 'Continuer',
			'consumption.place.permission.refuse' => 'Pas maintenant',
			'consumption.date' => 'Date',
			'consumption.newConsumption' => 'Nouvelle consommation',
			'consumption.form.newTitle' => 'Nouveau plein',
			'consumption.form.editTitle' => 'Modifier le plein',
			'consumption.form.close' => 'Fermer',
			'consumption.form.fuel' => 'Carburant',
			'consumption.form.trip' => 'Trajet',
			'consumption.form.computed' => 'Calculé',
			'consumption.form.partialHint' => 'Le réservoir n\'a pas été rempli jusqu\'en haut',
			'consumption.form.partialPending' => 'La consommation sera calculée au prochain plein complet.',
			'consumption.form.partialIncluded' => 'Pleins partiels précédents compris',
			'consumption.form.previousMileage' => ({required Object value}) => 'Relevé précédent : ${value}',
			'consumption.form.deleteConfirm' => ({required Object date}) => 'Supprimer le plein du ${date} ?',
			'consumption.form.discardConfirm' => 'Fermer sans enregistrer vos modifications ?',
			'consumption.form.discard' => 'Ne pas enregistrer',
			'consumption.form.saveError' => 'Le plein n\'a pas pu être enregistré. Vos saisies sont toujours là : réessayez.',
			'consumption.incomplete' => 'Consommation incomplète',
			'consumption.partial' => 'Plein partiel',
			'dashboard.title' => 'Dashboard',
			'dashboard.averageConsumption' => 'Consommation moyenne',
			'dashboard.averageCostPerKm' => 'Coût moyen par km',
			'dashboard.addConsumption' => 'Ajouter un plein',
			'dashboard.lastConsumptionInfo' => 'Infos sur le dernier plein',
			'dashboard.averageDistanceBetweenFillUps' => 'Distance moyenne entre les pleins',
			'dashboard.estimatedDistanceBeforeNextFillUp' => 'Distance estimée avant le prochain plein',
			'dashboard.distanceDriven' => 'Distance parcourue',
			'dashboard.expense' => 'Dépense',
			'dashboard.fillUps' => 'Nombre de pleins',
			'dashboard.date' => 'Date',
			'dashboard.literPrice' => 'Prix du litre',
			'dashboard.volume' => 'Volume',
			'dashboard.cost' => 'Coût',
			'dashboard.distance' => 'Distance',
			'dashboard.consumption' => 'Consommation',
			'dashboard.quickAction' => 'Action rapide',
			'dashboard.info' => 'Information',
			'dashboard.comparedToAverage' => ({required Object period}) => 'par rapport à la moyenne ${period}',
			'dashboard.edit.title' => 'Modifier le tableau de bord',
			'dashboard.edit.period' => 'Période des métriques',
			'dashboard.edit.done' => 'Terminer',
			'dashboard.edit.deleteAllConfirm' => 'Supprimer toutes les tuiles du tableau de bord ? Vous pourrez les rajouter ou restaurer les tuiles par défaut.',
			'dashboard.edit.cards' => 'Cartes affichées',
			'dashboard.edit.cardsHint' => 'Faites glisser une carte pour la déplacer.',
			'dashboard.edit.available' => 'Cartes à ajouter',
			'dashboard.edit.allAdded' => 'Toutes les cartes sont affichées.',
			'dashboard.edit.empty' => 'Aucune carte affichée',
			'dashboard.edit.add' => 'Ajouter la carte',
			'dashboard.edit.remove' => 'Retirer la carte',
			'dashboard.edit.expand' => 'Étendre à deux colonnes',
			'dashboard.edit.shrink' => 'Réduire à une colonne',
			'dashboard.welcome.title' => 'Bienvenue !',
			'dashboard.welcome.text' => 'Notez chaque plein, l\'app calcule le reste.',
			'dashboard.welcome.consumption' => 'Votre consommation, plein après plein',
			'dashboard.welcome.costs' => 'Ce que vous coûte vraiment chaque kilomètre',
			'dashboard.welcome.privacy' => 'Vos pleins restent sur votre téléphone, sans compte',
			'dashboard.welcome.addFirst' => 'Ajouter mon premier plein',
			'dashboard.welcome.importProfile' => 'J\'ai déjà un profil exporté',
			'history.title' => 'Historique',
			'history.messages.updated' => 'Plein modifié',
			'history.messages.deleted' => 'Plein supprimé',
			'history.messages.deletedAll' => 'Tous les pleins ont été supprimés',
			'history.messages.exported' => 'Export CSV terminé',
			'history.messages.deleteError' => 'Le plein n\'a pas pu être supprimé.',
			'history.filters.title' => 'Filtrer',
			'history.filters.allDates' => 'Toutes les dates',
			'history.filters.station' => 'Station',
			'history.filters.showAllStations' => ({required Object count}) => 'Afficher les ${count} stations',
			'history.filters.reset' => 'Réinitialiser',
			'history.filters.apply' => ({required Object count}) => 'Afficher les résultats (${count})',
			'history.filters.results' => ({required Object count, required Object total}) => 'Résultats : ${count} sur ${total}',
			'history.filters.noResults' => 'Aucun plein ne correspond aux filtres',
			'history.calendar.show' => 'Vue calendrier',
			'history.calendar.showList' => 'Vue liste',
			'history.calendar.empty' => 'Aucun plein ce mois-ci',
			'period.threeMonths' => '3 mois',
			'period.sixMonths' => '6 mois',
			'period.oneYear' => '1 an',
			'period.all' => 'Tout',
			'period.range.threeMonths' => 'sur 3 mois',
			'period.range.sixMonths' => 'sur 6 mois',
			'period.range.oneYear' => 'sur 1 an',
			'period.range.all' => 'depuis le début',
			'statistics.title' => 'Statistiques',
			'statistics.average' => 'Moyenne',
			'statistics.noDataForPeriod' => 'Aucune donnée sur cette période',
			'statistics.consumptionChart.title' => 'Consommation (L/100km)',
			'statistics.consumptionChart.fillUp' => 'Plein',
			'statistics.consumptionChart.movingAverage' => ({required Object count}) => 'Moyenne sur ${count} pleins',
			'statistics.expensesChart.title' => 'Dépenses mensuelles',
			'statistics.pricePerLiterChart.title' => 'Prix du litre',
			'statistics.costPerKmChart.title' => 'Coût par km',
			'statistics.edit.title' => 'Modifier les statistiques',
			'statistics.edit.hint' => 'Faites glisser une tuile pour la déplacer.',
			'statistics.edit.deleteAllConfirm' => 'Supprimer toutes les tuiles de la page, y compris vos graphiques ? Vous pourrez restaurer les tuiles par défaut.',
			'statistics.edit.done' => 'Terminer',
			'statistics.monthlyComparison.title' => 'Comparaison mensuelle',
			'statistics.monthlyComparison.subtitle' => 'Dépenses du dernier mois terminé, comparées à l\'année précédente',
			'statistics.monthlyComparison.notEnoughData' => 'Pas encore de comparaison : aucune dépense sur l\'un des deux mois',
			'statistics.bestWorstFillUp.title' => 'Meilleur et pire plein',
			'statistics.bestWorstFillUp.best' => 'Meilleur',
			'statistics.bestWorstFillUp.worst' => 'Pire',
			'statistics.bestWorstFillUp.notEnoughData' => 'Il faut au moins deux pleins sur cette période',
			'statistics.chart.add' => 'Ajouter un graphique',
			'statistics.chart.newTitle' => 'Nouveau graphique',
			'statistics.chart.editTitle' => 'Modifier le graphique',
			'statistics.chart.preview' => 'Aperçu',
			'statistics.chart.title' => 'Titre',
			'statistics.chart.titleHint' => 'Ex. : Prix du litre',
			'statistics.chart.type' => 'Type',
			'statistics.chart.kind.line' => 'Courbe',
			'statistics.chart.kind.bar' => 'Barres',
			'statistics.chart.data' => 'Données',
			'statistics.chart.addSeries' => 'Ajouter une donnée',
			'statistics.chart.removeSeries' => 'Retirer cette donnée',
			'statistics.chart.metric' => 'Donnée',
			'statistics.chart.aggregation' => 'Regroupement',
			'statistics.chart.movingAverage' => 'Moyenne mobile',
			'statistics.chart.movingAverageNone' => 'Aucune',
			'statistics.chart.movingAverageCount' => ({required Object count}) => 'Sur ${count} pleins',
			'statistics.chart.style' => 'Style',
			'statistics.chart.styles.main' => 'Principal',
			'statistics.chart.styles.light' => 'Discret',
			'statistics.chart.color' => 'Couleur',
			'statistics.chart.options' => 'Options',
			'statistics.chart.averageLine' => 'Ligne de moyenne',
			'statistics.chart.yFromZero' => 'Axe vertical à partir de 0',
			'statistics.chart.trend' => 'Courbe de tendance',
			'statistics.chart.separateScale' => 'Échelle séparée (axe de droite)',
			'statistics.chart.separateScaleForced' => 'Unité différente de la première donnée',
			'statistics.chart.leftAxisName' => 'Nom de l\'axe de gauche',
			'statistics.chart.rightAxisName' => 'Nom de l\'axe de droite',
			'statistics.chart.axisNameHelper' => 'Facultatif : vide, le nom est automatique',
			'statistics.chart.trendLegend' => ({required Object value}) => 'Tendance : ${value} / mois',
			'statistics.chart.save' => 'Enregistrer',
			'statistics.chart.edit' => 'Modifier',
			'statistics.chart.deleteConfirm' => ({required Object title}) => 'Supprimer le graphique « ${title} » ?',
			'statistics.chart.noCharts' => 'Aucune tuile',
			'statistics.chart.metrics.litersPer100km' => 'Consommation',
			'statistics.chart.metrics.costPerKm' => 'Coût par km',
			'statistics.chart.metrics.pricePerLiter' => 'Prix du litre',
			'statistics.chart.metrics.totalPrice' => 'Dépense',
			'statistics.chart.metrics.liters' => 'Volume',
			'statistics.chart.metrics.distance' => 'Distance',
			'statistics.chart.metrics.fillUps' => 'Nombre de pleins',
			'statistics.chart.aggregations.perFillUp' => 'Par plein',
			'statistics.chart.aggregations.monthlySum' => 'Total par mois',
			'statistics.chart.aggregations.monthlyAverage' => 'Moyenne par mois',
			'statistics.chart.seriesLabel.movingAverage' => ({required Object metric, required Object count}) => '${metric} (moy. ${count} pleins)',
			'statistics.chart.seriesLabel.monthlySum' => ({required Object metric}) => '${metric} (total/mois)',
			'statistics.chart.seriesLabel.monthlyAverage' => ({required Object metric}) => '${metric} (moy./mois)',
			'statistics.stationsRanking.title' => 'Stations les moins chères',
			'statistics.stationsRanking.notEnoughData' => 'Il faut au moins deux stations localisées avec un prix sur cette période',
			'statistics.stationsRanking.showAll' => ({required Object count}) => 'Tout afficher (${count})',
			'statistics.stationsRanking.showLess' => 'Réduire',
			'statistics.stationsRanking.fillUps' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n, one: '${n} plein', other: '${n} pleins', ), 
			'statistics.stationsMap.title' => 'Carte des lieux de pleins',
			'statistics.stationsMap.empty' => 'Aucun plein localisé sur cette période',
			'statistics.stationsMap.offline' => 'Impossible de charger la carte hors connexion',
			'statistics.stationsMap.partiallyOffline' => 'Hors connexion : carte incomplète',
			'statistics.stationsMap.unavailable' => 'La carte est indisponible pour le moment',
			'statistics.stationsMap.retry' => 'Réessayer',
			'statistics.stationsMap.open' => 'Ouvrir la carte en plein écran',
			'statistics.stationsMap.averagePrice' => 'Prix moyen',
			'statistics.stationsMap.lastFillUp' => 'Dernier plein',
			'statistics.noFillUp' => 'Vos statistiques apparaîtront ici dès votre premier plein.',
			_ => null,
		};
	}
}
