import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:statisfuel/global/region/app_formats.dart';
import 'package:statisfuel/i18n/strings.g.dart';

import 'region_state.dart';

/// Applies and saves the language, the date format and the currency.
class RegionCubit extends Cubit<RegionState> with WidgetsBindingObserver {
  final SharedPreferences _preferences;

  static const String _languageKey = 'language';
  static const String _dateFormatKey = 'date_format';
  static const String _currencyKey = 'currency';

  RegionCubit(this._preferences) : super(_read(_preferences)) {
    _apply(state);
    WidgetsBinding.instance.addObserver(this);
  }

  static RegionState _read(SharedPreferences preferences) => RegionState(
        chosenLanguage:
            AppLocale.values.asNameMap()[preferences.getString(_languageKey)],
        chosenDateFormat: AppDateFormat.values
            .asNameMap()[preferences.getString(_dateFormatKey)],
        chosenCurrency:
            AppCurrency.values.asNameMap()[preferences.getString(_currencyKey)],
        deviceLocales: WidgetsBinding.instance.platformDispatcher.locales,
      );

  /// Reads the saved settings again.
  void reload() => _update(_read(_preferences));

  Future<void> setLanguage(AppLocale? language) {
    _update(state.copyWith(chosenLanguage: () => language));
    return _save(_languageKey, language);
  }

  Future<void> setDateFormat(AppDateFormat? format) {
    _update(state.copyWith(chosenDateFormat: () => format));
    return _save(_dateFormatKey, format);
  }

  Future<void> setCurrency(AppCurrency? currency) {
    _update(state.copyWith(chosenCurrency: () => currency));
    return _save(_currencyKey, currency);
  }

  /// The language or the region of the phone changed.
  @override
  void didChangeLocales(List<Locale>? locales) =>
      _update(state.copyWith(deviceLocales: locales));

  @override
  Future<void> close() {
    WidgetsBinding.instance.removeObserver(this);
    return super.close();
  }

  Future<void> _save(String key, Enum? value) => value == null
      ? _preferences.remove(key)
      : _preferences.setString(key, value.name);

  void _update(RegionState next) {
    // First: the widgets rebuilt by the new state read these formats.
    _apply(next);
    emit(next);
  }

  static void _apply(RegionState state) {
    AppFormats.date = state.dateFormat;
    AppFormats.currency = state.currency;
    Intl.defaultLocale = state.language.languageCode;
    if (LocaleSettings.currentLocale != state.language) {
      LocaleSettings.setLocaleSync(state.language);
    }
  }
}
