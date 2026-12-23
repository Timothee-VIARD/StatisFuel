import 'package:intl/intl.dart';
import 'package:statisfuel/i18n/strings.g.dart';

/// Format of the numeric dates. The names are saved.
enum AppDateFormat {
  dayMonthYear('dd/MM/yyyy'),
  monthDayYear('MM/dd/yyyy'),
  dayMonthYearDots('dd.MM.yyyy'),
  dayMonthYearDashes('dd-MM-yyyy'),
  yearMonthDay('yyyy-MM-dd');

  final String pattern;

  const AppDateFormat(this.pattern);

  /// The last day of the year, so that the day is never read as the month.
  String get example =>
      DateFormat(pattern).format(DateTime(DateTime.now().year, 12, 31));
}

/// Currencies of the amounts, which are never converted. The names are saved.
enum AppCurrency {
  eur('€', {}),
  usd(r'$', {'US', 'EC', 'SV', 'PR'}),
  gbp('£', {'GB'}),
  chf('CHF', {'CH', 'LI'}),
  cad(r'$', {'CA'}),
  aud(r'$', {'AU'}),
  brl(r'R$', {'BR'}),
  mxn(r'$', {'MX'}),
  ars(r'$', {'AR'}),
  clp(r'$', {'CL'}),
  cop(r'$', {'CO'}),
  pln('zł', {'PL'}),
  czk('Kč', {'CZ'}),
  huf('Ft', {'HU'}),
  ron('lei', {'RO'}),
  sek('kr', {'SE'}),
  nok('kr', {'NO'}),
  dkk('kr', {'DK'}),
  mad('DH', {'MA'}),
  tnd('DT', {'TN'}),
  dzd('DA', {'DZ'}),
  xof('CFA', {'SN', 'CI', 'ML', 'BF', 'BJ', 'TG', 'NE', 'GW'});

  final String symbol;

  /// Countries where it is the automatic currency.
  final Set<String> countries;

  const AppCurrency(this.symbol, this.countries);

  /// Code and symbol: "EUR €".
  String get label {
    final code = name.toUpperCase();
    return code == symbol ? code : '$code $symbol';
  }

  /// The euro for the countries that are not listed.
  static AppCurrency ofCountry(String? country) => values.firstWhere(
        (currency) => currency.countries.contains(country),
        orElse: () => eur,
      );
}

/// Formats in use, like the current locale of the translations: changed by
/// `RegionCubit` only.
abstract final class AppFormats {
  static AppDateFormat date = AppDateFormat.dayMonthYear;
  static AppCurrency currency = AppCurrency.eur;

  static String get price => currency.symbol;
  static String get pricePerLiter => '${currency.symbol}/L';
  static String get costPerKm => '${currency.symbol}/km';

  /// Number format of the language of the app.
  static NumberFormat number(String pattern) =>
      NumberFormat(pattern, LocaleSettings.currentLocale.languageCode);

  /// [number] followed by [unit]. In English, the currency comes first:
  /// "$1.70/L".
  static String withUnit(String number, String unit) {
    final symbol = currency.symbol;
    if (LocaleSettings.currentLocale != AppLocale.en ||
        !unit.startsWith(symbol)) {
      return '$number $unit';
    }
    final isNegative = number.startsWith('-');
    final space = RegExp(r'\w$').hasMatch(symbol) ? ' ' : '';
    return '${isNegative ? '-' : ''}$symbol$space'
        '${isNegative ? number.substring(1) : number}'
        '${unit.substring(symbol.length)}';
  }
}
