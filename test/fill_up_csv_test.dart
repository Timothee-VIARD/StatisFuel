import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/repositories/consumption/fill_up_csv.dart';
import 'package:statisfuel/utils/csv.dart';

const header = 'Date,Total Price,Price Per Liter,Liters,Distance,Mileage,Place';

final fillUps = [
  Consumption(
    date: DateTime(2026, 3, 14, 18, 30, 12, 345, 678),
    totalPrice: 66.5,
    pricePerLiter: 1.799,
    liters: 36.96,
    distance: 612,
    mileage: 10612,
    location: Location(
      street: '1 rue "A"',
      locality: 'Lyon',
      latitude: 45.76,
      longitude: 4.83,
    ),
  ),
  Consumption(date: DateTime(2026, 2, 3), totalPrice: 50),
];

List<String> describe(List<Consumption> list) =>
    list.map((fillUp) => '$fillUp').toList();

/// The only fill-up of a file with one line.
Consumption one(String content, {bool monthFirst = false}) =>
    FillUpCsv.decode(content, monthFirst: monthFirst).single;

void main() {
  test('an exported file is read back unchanged', () {
    final decoded = FillUpCsv.decode(FillUpCsv.encode(fillUps));
    expect(describe(decoded), describe(fillUps));
  });

  test('every end of line and the UTF-8 mark are accepted', () {
    final csv = FillUpCsv.encode(fillUps);
    for (final content in [
      csv.replaceAll('\r\n', '\n'),
      csv.replaceAll('\r\n', '\r'),
      '\uFEFF$csv\r\n\r\n',
    ]) {
      expect(describe(FillUpCsv.decode(content)), describe(fillUps));
    }
  });

  test('a file saved again by a French spreadsheet', () {
    final decoded = FillUpCsv.decode(
      '${header.replaceAll(',', ';')}\r\n'
      '14/03/2026 18:30;66,5;1,799;36,96;612;10 612;"1 rue A, Lyon"\r\n'
      '03/02/2026;50;;;;;\r\n'
      ';;;;;;\r\n',
    );
    expect(decoded, hasLength(2));
    final first = decoded.first;
    expect(first.date, DateTime(2026, 3, 14, 18, 30));
    expect(first.totalPrice, 66.5);
    expect(first.pricePerLiter, 1.799);
    expect(first.mileage, 10612);
    expect(first.location!.title, '1 rue A, Lyon');
    expect(decoded.last.date, DateTime(2026, 2, 3));
    expect(decoded.last.liters, isNull);
  });

  test('a file whose lines were saved in a single cell', () {
    String quote(String line) => '"${line.replaceAll('"', '""')}"';
    final lines = const LineSplitter().convert(FillUpCsv.encode(fillUps));
    for (final first in [lines.first, quote(lines.first)]) {
      final content = [first, ...lines.skip(1).map(quote)].join('\r\n');
      expect(describe(FillUpCsv.decode(content)), describe(fillUps));
    }
  });

  test('moved and removed columns', () {
    final fillUp = one('Liters\tDate\tMileage\n40\t2026-03-14\t1200');
    expect(fillUp.liters, 40);
    expect(fillUp.mileage, 1200);
    expect(fillUp.totalPrice, isNull);
  });

  group('numbers', () {
    Consumption read(String price, String mileage) =>
        one('Date;Total Price;Mileage\n2026-03-14;$price;$mileage');

    test('commas and points, with or without thousands', () {
      for (final (price, mileage, expected) in [
        ('66,5', '10600', 10600.0),
        ('66.5', '10,600', 10600.0),
        ('66,5', '10.600,5', 10600.5),
        ('66.5', '10,600.5', 10600.5),
        ('66,50', '1.234.567', 1234567.0),
        ('66.5', "10'600", 10600.0),
        ('66,5', '10\u202F600', 10600.0),
      ]) {
        final fillUp = read(price, mileage);
        expect(fillUp.totalPrice, 66.5, reason: price);
        expect(fillUp.mileage, expected, reason: mileage);
      }
      // Alone, a comma is the decimal one: "1,799" per liter.
      expect(read('1,799', '').totalPrice, 1.799);
    });

    test('anything else is refused, never guessed', () {
      for (final value in ['abc', '-5', '1,2,3', '12.34.56', '66 €', 'NaN']) {
        expect(
          () => read(value, '1'),
          throwsA(
            isA<InvalidCsvLineException>()
                .having((error) => error.line, 'line', 2)
                .having((error) => error.value, 'value', value),
          ),
          reason: value,
        );
      }
    });
  });

  group('dates', () {
    DateTime read(String date, {bool monthFirst = false, String after = ''}) =>
        FillUpCsv.decode(
          'Date;Liters\n$date;1\n$after',
          monthFirst: monthFirst,
        ).first.date;

    test('the order comes from the file, then from the app', () {
      expect(read('03/04/2026'), DateTime(2026, 4, 3));
      expect(read('03/04/2026', monthFirst: true), DateTime(2026, 3, 4));
      expect(read('03/04/2026', after: '03/25/2026;1'), DateTime(2026, 3, 4));
      expect(
        read('03/04/2026', monthFirst: true, after: '25/03/2026;1'),
        DateTime(2026, 4, 3),
      );
      expect(read('14.03.26 8:05'), DateTime(2026, 3, 14, 8, 5));
      expect(read('3/14/2026 12:05 AM'), DateTime(2026, 3, 14, 0, 5));
      expect(read('2026-03-14 18:30:15'), DateTime(2026, 3, 14, 18, 30, 15));
    });

    test('a date that does not exist is refused', () {
      for (final date in ['31/02/2026', '2026-13-01', '', 'hier', '46095']) {
        expect(
          () => read(date),
          throwsA(isA<InvalidCsvLineException>()),
          reason: date,
        );
      }
    });
  });

  test('another file is refused', () {
    for (final content in [
      '',
      '\n\n',
      'Hello',
      'Name,Age\nA,3',
      'Date,Name\n2026-03-14,A',
      // A renamed column: its values would be lost.
      '${header.replaceFirst('Liters', 'Litres')}\n2026-03-14,1,1,1,1,1,',
    ]) {
      expect(
        () => FillUpCsv.decode(content),
        throwsA(isA<InvalidCsvException>()),
        reason: content,
      );
    }
    expect(FillUpCsv.decode(header), isEmpty);
  });

  test('shifted values are refused', () {
    expect(
      () => FillUpCsv.decode('Date,Total Price,Liters\n2026-03-14,66,5,40,2'),
      throwsA(isA<InvalidCsvLineException>()),
    );
  });

  test('the lines are numbered as in the spreadsheet', () {
    expect(
      () =>
          FillUpCsv.decode('sep=;\nDate;Liters\n2026-03-14;1\n\n2026-03-15;x'),
      throwsA(
        isA<InvalidCsvLineException>().having((e) => e.line, 'line', 5),
      ),
    );
  });

  test('importing twice adds nothing', () {
    final file = FillUpCsv.decode(FillUpCsv.encode(fillUps));
    expect(FillUpCsv.withoutDuplicates(file, fillUps), isEmpty);
    expect(FillUpCsv.withoutDuplicates(file, [fillUps.last]), [file.first]);

    // Seconds dropped by a spreadsheet.
    final rounded = fillUps.first.copyWith(date: DateTime(2026, 3, 14, 18, 30));
    expect(FillUpCsv.withoutDuplicates([rounded], fillUps), isEmpty);

    // Two identical fill-ups of a file are not duplicates of each other.
    final twins = [fillUps.last, fillUps.last];
    expect(FillUpCsv.withoutDuplicates(twins, const []), hasLength(2));
    expect(FillUpCsv.withoutDuplicates(twins, [fillUps.last]), hasLength(1));
  });

  test('the older encoding of Excel is read', () {
    expect(CsvUtils.decodeText(utf8.encode('Orléans')), 'Orléans');
    expect(CsvUtils.decodeText(latin1.encode('Orléans')), 'Orléans');
  });
}
