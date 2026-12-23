import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart' show Locale;
import 'package:statisfuel/global/region/app_formats.dart';
import 'package:statisfuel/i18n/strings.g.dart';

/// Language, date format and currency chosen by the user. Null: automatic,
/// from the language and the region of the phone.
class RegionState extends Equatable {
  final AppLocale? chosenLanguage;
  final AppDateFormat? chosenDateFormat;
  final AppCurrency? chosenCurrency;

  /// Languages of the phone, the preferred one first.
  final List<Locale> deviceLocales;

  const RegionState({
    this.chosenLanguage,
    this.chosenDateFormat,
    this.chosenCurrency,
    this.deviceLocales = const [],
  });

  AppLocale get language => chosenLanguage ?? automaticLanguage;
  AppDateFormat get dateFormat => chosenDateFormat ?? automaticDateFormat;
  AppCurrency get currency => chosenCurrency ?? automaticCurrency;

  /// First language of the phone that is translated, otherwise English.
  AppLocale get automaticLanguage {
    for (final locale in deviceLocales) {
      for (final language in AppLocale.values) {
        if (language.languageCode == locale.languageCode) {
          return language;
        }
      }
    }
    return AppLocale.en;
  }

  /// Follows the language, chosen or not. In English, it depends on the
  /// country.
  AppDateFormat get automaticDateFormat => switch (language) {
        AppLocale.de => AppDateFormat.dayMonthYearDots,
        AppLocale.en when _country == 'US' => AppDateFormat.monthDayYear,
        _ => AppDateFormat.dayMonthYear,
      };

  /// Follows the region and not the language: reading the app in English
  /// does not change the currency of the amounts.
  AppCurrency get automaticCurrency => AppCurrency.ofCountry(_country);

  String? get _country => deviceLocales
      .map((locale) => locale.countryCode)
      .where((country) => country != null && country.isNotEmpty)
      .firstOrNull;

  RegionState copyWith({
    AppLocale? Function()? chosenLanguage,
    AppDateFormat? Function()? chosenDateFormat,
    AppCurrency? Function()? chosenCurrency,
    List<Locale>? deviceLocales,
  }) {
    return RegionState(
      chosenLanguage:
          chosenLanguage != null ? chosenLanguage() : this.chosenLanguage,
      chosenDateFormat:
          chosenDateFormat != null ? chosenDateFormat() : this.chosenDateFormat,
      chosenCurrency:
          chosenCurrency != null ? chosenCurrency() : this.chosenCurrency,
      deviceLocales: deviceLocales ?? this.deviceLocales,
    );
  }

  @override
  List<Object?> get props =>
      [chosenLanguage, chosenDateFormat, chosenCurrency, deviceLocales];
}
