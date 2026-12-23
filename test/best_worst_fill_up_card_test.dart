import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/statistics/cards/best_worst_fill_up_card.dart';
import 'package:statisfuel/theme/theme_builder.dart';

Consumption fillUp(int month, double? liters, {double? distance = 100}) =>
    Consumption(
      date: DateTime(2026, month, 10),
      liters: liters,
      distance: distance,
      location: Location(locality: 'Ville $month'),
    );

void main() {
  group('bestAndWorstFillUps', () {
    test('finds the lowest and highest consumption', () {
      final result = bestAndWorstFillUps(
        [fillUp(1, 6), fillUp(2, 5), fillUp(3, 8), fillUp(4, 7)],
      )!;
      expect(result.best.date.month, 2);
      expect(result.worst.date.month, 3);
    });

    test('handles two fill-ups in both orders', () {
      for (final data in [
        [fillUp(1, 5), fillUp(2, 6)],
        [fillUp(2, 5), fillUp(1, 6)],
      ]) {
        final result = bestAndWorstFillUps(data)!;
        expect(result.best, same(data[0]));
        expect(result.worst, same(data[1]));
      }
    });

    test('ignores fill-ups before the period', () {
      final result = bestAndWorstFillUps(
        [fillUp(1, 1), fillUp(2, 6), fillUp(3, 5)],
        from: DateTime(2026, 2, 10),
      )!;
      expect(result.best.date.month, 3);
      expect(result.worst.date.month, 2);
    });

    test('ignores unknown and zero consumptions', () {
      expect(
        bestAndWorstFillUps([
          fillUp(1, 6),
          fillUp(2, null),
          fillUp(3, 0),
          fillUp(4, 40, distance: 0),
        ]),
        isNull,
      );
    });

    test('keeps the most recent fill-up on a tie', () {
      final result = bestAndWorstFillUps(
        [fillUp(1, 5), fillUp(2, 5), fillUp(3, 8), fillUp(4, 8)],
      )!;
      expect(result.best.date.month, 2);
      expect(result.worst.date.month, 4);
    });

    test('returns two different fill-ups when all are equal', () {
      final result =
          bestAndWorstFillUps([fillUp(1, 6), fillUp(2, 6), fillUp(3, 6)])!;
      expect(result.best, isNot(same(result.worst)));
    });
  });

  for (final dark in [false, true]) {
    testWidgets('card renders (dark: $dark)', (tester) async {
      await initializeDateFormatting('fr');
      tester.view.physicalSize = const Size(320, 600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      Future<void> pump(List<Consumption> data) => tester.pumpWidget(
            TranslationProvider(
              child: MaterialApp(
                theme: dark
                    ? ThemeBuilder.getDarkTheme()
                    : ThemeBuilder.getLightTheme(),
                home: Scaffold(body: BestWorstFillUpCard(data: data)),
              ),
            ),
          );

      await pump([fillUp(1, 5), fillUp(2, 6.5)]);
      expect(find.text('5,00 L/100km'), findsOneWidget);
      expect(find.text('6,50 L/100km'), findsOneWidget);
      expect(find.text('Ville 1'), findsOneWidget);

      await pump([fillUp(1, 5)]);
      expect(
        find.text(t.statistics.bestWorstFillUp.notEnoughData),
        findsOneWidget,
      );
    });
  }
}
