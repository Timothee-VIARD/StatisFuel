import 'package:csv/csv.dart';
import 'package:statisfuel/collections/collections.dart';

/// The file is not a list of fill-ups.
class InvalidCsvException implements Exception {
  const InvalidCsvException();

  @override
  String toString() => 'InvalidCsvException';
}

/// A value of the file cannot be read.
class InvalidCsvLineException implements Exception {
  /// As numbered by a spreadsheet.
  final int line;
  final String value;

  const InvalidCsvLineException(this.line, this.value);

  @override
  String toString() => 'InvalidCsvLineException: line $line, "$value"';
}

/// Fill-ups in a CSV file, exported by the app and maybe saved again by a
/// spreadsheet since: other separators, decimal commas, dates in the format of
/// the computer, moved columns...
///
/// Throws instead of guessing: a fill-up is never skipped nor changed in
/// silence. [monthFirst] reads the dates like 03/04/2026 when no date of the
/// file tells the order.
abstract final class FillUpCsv {
  static const _date = 'date';
  static const _place = 'place';
  static const _partial = 'partial';
  static const _numbers = [
    'total price',
    'price per liter',
    'liters',
    'distance',
    'mileage',
  ];

  /// First line of the exported files, in the order of [encode].
  static const _header = [
    'Date',
    'Total Price',
    'Price Per Liter',
    'Liters',
    'Distance',
    'Mileage',
    'Place',
    'Partial',
  ];

  static String encode(List<Consumption> fillUps) =>
      const ListToCsvConverter().convert([
        _header,
        for (final fillUp in fillUps)
          [
            fillUp.date.toIso8601String(),
            fillUp.totalPrice ?? '',
            fillUp.pricePerLiter ?? '',
            fillUp.liters ?? '',
            fillUp.distance ?? '',
            fillUp.mileage ?? '',
            fillUp.location?.toString() ?? '',
            fillUp.isPartial ? 'yes' : '',
          ],
      ]);

  static List<Consumption> decode(String content, {bool monthFirst = false}) {
    final (rows, separator) = _read(content);
    final headerIndex = rows.indexWhere((row) => row.any((c) => c.isNotEmpty));
    if (headerIndex < 0) {
      throw const InvalidCsvException();
    }
    final header = [
      for (final cell in rows[headerIndex]) cell.toLowerCase(),
    ];
    final columns = [_date, ..._numbers, _place];
    final missing = columns.where((name) => !header.contains(name));
    // Not in the files of the first versions: never reported as missing.
    final unknown = header.where(
      (name) =>
          name.isNotEmpty && name != _partial && !columns.contains(name),
    );
    // A missing column next to an unknown one was probably renamed: its
    // values would be lost.
    if (!header.contains(_date) ||
        !_numbers.any(header.contains) ||
        (missing.isNotEmpty && unknown.isNotEmpty)) {
      throw const InvalidCsvException();
    }

    final lines = [
      for (var i = headerIndex + 1; i < rows.length; i++)
        if (rows[i].any((cell) => cell.isNotEmpty))
          (number: i + 1, row: rows[i]),
    ];
    String cell(List<String> row, String column) {
      final index = header.indexOf(column);
      return index < 0 || index >= row.length ? '' : row[index];
    }

    final numbers = _NumberReader([
      for (final line in lines)
        for (final name in _numbers) cell(line.row, name),
    ]);
    final dates = _DateReader(
      [for (final line in lines) cell(line.row, _date)],
      monthFirst: monthFirst,
    );

    return [
      for (final (:number, :row) in lines)
        () {
          // More values than columns: they are shifted, for example by an
          // unquoted decimal comma.
          if (row.length > header.length &&
              row.skip(header.length).any((value) => value.isNotEmpty)) {
            throw InvalidCsvLineException(number, row.join(separator));
          }
          T read<T>(String column, T? Function(String value) parse) {
            final value = cell(row, column);
            return parse(value) ??
                (throw InvalidCsvLineException(number, value));
          }

          double? numberOf(String column) =>
              cell(row, column).isEmpty ? null : read(column, numbers.parse);

          return Consumption(
            date: read(_date, dates.parse),
            totalPrice: numberOf(_numbers[0]),
            pricePerLiter: numberOf(_numbers[1]),
            liters: numberOf(_numbers[2]),
            distance: numberOf(_numbers[3]),
            mileage: numberOf(_numbers[4]),
            location: _parsePlace(cell(row, _place)),
            isPartial: read(_partial, _parseBool),
          );
        }(),
    ];
  }

  /// Fill-ups of [imported] that are not in [saved] yet: importing the same
  /// file twice adds nothing.
  static List<Consumption> withoutDuplicates(
    List<Consumption> imported,
    List<Consumption> saved,
  ) {
    // Counted: two identical fill-ups of a file are both kept.
    final counts = <Object, int>{};
    for (final fillUp in saved) {
      counts.update(_keyOf(fillUp), (count) => count + 1, ifAbsent: () => 1);
    }
    return imported.where((fillUp) {
      final key = _keyOf(fillUp);
      final count = counts[key] ?? 0;
      counts[key] = count - 1;
      return count <= 0;
    }).toList();
  }

  /// To the minute and to the cent: a spreadsheet may drop the rest.
  static Object _keyOf(Consumption fillUp) {
    int? round(double? value) => value == null ? null : (value * 100).round();
    final date = fillUp.date;
    return (
      DateTime(date.year, date.month, date.day, date.hour, date.minute),
      round(fillUp.totalPrice),
      round(fillUp.liters),
      round(fillUp.distance),
      round(fillUp.mileage),
    );
  }

  /// Trimmed cells, empty when there is no value, and their separator.
  static (List<List<String>>, String) _read(String content) {
    var text = content.replaceAll('\r\n', '\n').replaceAll('\r', '\n');
    if (text.startsWith('\uFEFF')) {
      text = text.substring(1);
    }
    // Written by Excel, or for it, above the header.
    final hint = RegExp(r'^sep=(.)\n', caseSensitive: false).firstMatch(text);
    if (hint != null) {
      // The line stays, empty, to keep the numbers of the lines.
      text = text.substring(hint.end - 1);
    }
    final header = text
        .split('\n')
        .firstWhere((l) => l.trim().isNotEmpty, orElse: () => '');
    final separator = [',', ';', '\t'].reduce(
      (a, b) =>
          b.allMatches(header).length > a.allMatches(header).length ? b : a,
    );
    List<List<dynamic>> parse(String source) => CsvToListConverter(
          fieldDelimiter: separator,
          eol: '\n',
          shouldParseNumbers: false,
        ).convert(source);

    return (
      [
        for (final row in parse(text))
          [
            // A spreadsheet expecting another separator writes the whole line
            // in one quoted cell.
            for (final cell
                in row.length == 1 && '${row[0]}'.contains(separator)
                    ? parse('${row[0]}').first
                    : row)
              switch ('$cell'.trim()) { 'null' => '', final value => value },
          ],
      ],
      separator,
    );
  }

  static bool? _parseBool(String value) => switch (value.toLowerCase()) {
        'yes' || 'true' || '1' => true,
        '' || 'no' || 'false' || '0' => false,
        _ => null,
      };

  static Location? _parsePlace(String value) {
    if (value.isEmpty) {
      return null;
    }
    // As exported, or typed in the spreadsheet.
    return value.split(',').length == 13
        ? Location().fromString(value)
        : Location.typed(value);
  }
}

/// Decimal point or comma, with or without thousands separators.
class _NumberReader {
  /// The commas of the file separate thousands: "10,600" is 10600.
  final bool _commaThousands;

  _NumberReader(List<String> values)
      : _commaThousands =
            // Unless a comma is followed by one or two digits, as in "66,5".
            values.any(RegExp(r'\.\d+$').hasMatch) &&
                !values.any(RegExp(r'^[^.]*,(\d{1,2}|\d{4,})$').hasMatch);

  double? parse(String value) {
    // Every kind of space, and the apostrophes of Switzerland.
    final text = value.replaceAll(RegExp(r"[\s\u00A0\u202F'’]"), '');
    final comma = text.lastIndexOf(',');
    final point = text.lastIndexOf('.');
    final bool isCommaDecimal;
    if (comma >= 0 && point >= 0) {
      isCommaDecimal = comma > point;
    } else {
      isCommaDecimal = comma >= 0 && !_commaThousands;
    }
    final (decimal, thousands) = isCommaDecimal ? (',', '.') : ('.', ',');
    final parts = text.split(decimal);
    // "1.234.567": the only separator is repeated.
    final isRepeated = parts.length > 2 && !text.contains(thousands);
    final whole = isRepeated ? text : parts.first;
    final decimals = isRepeated || parts.length < 2 ? '0' : parts[1];
    final separator = RegExp.escape(isRepeated ? decimal : thousands);
    if ((!isRepeated && parts.length > 2) ||
        !RegExp('^(\\d+|\\d{1,3}($separator\\d{3})+)\$').hasMatch(whole) ||
        !RegExp(r'^\d+$').hasMatch(decimals)) {
      return null;
    }
    return double.parse('${whole.replaceAll(RegExp('[.,]'), '')}.$decimals');
  }
}

/// ISO dates, as exported, or numeric dates of a spreadsheet.
class _DateReader {
  static final _iso = RegExp(
    r'^(\d{4})[-/.](\d{1,2})[-/.](\d{1,2})'
    r'(?:[T ]+(\d{1,2}):(\d{2})(?::(\d{2})(?:[.,](\d{1,6})\d*)?)?)?$',
  );
  static final _numeric = RegExp(
    r'^(\d{1,2})[-/.](\d{1,2})[-/.](\d{4}|\d{2})'
    r'(?:[T ,]+(\d{1,2}):(\d{2})(?::(\d{2}))?\s*([AaPp][Mm])?)?$',
  );

  final bool _monthFirst;

  /// Without any date after the 12th, the order is the one of the app.
  _DateReader(List<String> values, {required bool monthFirst})
      : _monthFirst = _isMonthFirst(values) ?? monthFirst;

  static bool? _isMonthFirst(List<String> values) {
    for (final value in values) {
      final match = _numeric.firstMatch(value);
      if (match != null) {
        if (int.parse(match[1]!) > 12) {
          return false;
        }
        if (int.parse(match[2]!) > 12) {
          return true;
        }
      }
    }
    return null;
  }

  DateTime? parse(String value) {
    int number(String? digits) => int.parse(digits ?? '0');

    final iso = _iso.firstMatch(value);
    if (iso != null) {
      return _build(
        number(iso[1]),
        number(iso[2]),
        number(iso[3]),
        number(iso[4]),
        number(iso[5]),
        number(iso[6]),
        number((iso[7] ?? '').padRight(6, '0')),
      );
    }
    final match = _numeric.firstMatch(value);
    if (match == null) {
      return null;
    }
    final year = number(match[3]);
    var hour = number(match[4]);
    final half = match[7]?.toLowerCase();
    if (half != null) {
      if (hour < 1 || hour > 12) {
        return null;
      }
      hour = hour % 12 + (half == 'pm' ? 12 : 0);
    }
    return _build(
      year < 100 ? 2000 + year : year,
      number(match[_monthFirst ? 1 : 2]),
      number(match[_monthFirst ? 2 : 1]),
      hour,
      number(match[5]),
      number(match[6]),
    );
  }

  /// Null for a date that does not exist, like the 31st of February.
  static DateTime? _build(
    int year,
    int month,
    int day,
    int hour,
    int minute,
    int second, [
    int microsecond = 0,
  ]) {
    if (hour > 23 || minute > 59 || second > 59) {
      return null;
    }
    final date =
        DateTime(year, month, day, hour, minute, second, 0, microsecond);
    return date.month == month && date.day == day ? date : null;
  }
}
