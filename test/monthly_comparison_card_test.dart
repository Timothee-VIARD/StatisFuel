import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/statistics/cards/monthly_comparison_card.dart';
import 'package:statisfuel/theme/app_colors.dart';
import 'package:statisfuel/theme/theme_builder.dart';

Consumption fillUp(int year, int month, int day, double? price) =>
    Consumption(date: DateTime(year, month, day), totalPrice: price);

void main() {
  group('compareWithLastYear', () {
    test('adds up the last complete month and the same one a year earlier', () {
      final result = compareWithLastYear(
        [
          fillUp(2024, 5, 1, 60),
          fillUp(2024, 5, 31, 60.5),
          fillUp(2025, 4, 30, 1),
          fillUp(2025, 5, 1, 100),
          fillUp(2025, 5, 31, 28.45),
          // Current month.
          fillUp(2025, 6, 1, 1),
        ],
        now: DateTime(2025, 6, 15),
      );
      expect(result.month, DateTime(2025, 5));
      expect(result.total, closeTo(128.45, 1e-9));
      expect(result.previousMonth, DateTime(2024, 5));
      expect(result.previous, closeTo(120.5, 1e-9));
    });

    test('compares December in January', () {
      final result = compareWithLastYear([], now: DateTime(2026, 1, 31));
      expect(result.month, DateTime(2025, 12));
      expect(result.previousMonth, DateTime(2024, 12));
    });

    test('has no total without any known price', () {
      final result = compareWithLastYear(
        [fillUp(2025, 5, 1, null), fillUp(2024, 5, 1, 0)],
        now: DateTime(2025, 6),
      );
      expect(result.total, isNull);
      expect(result.previous, isNull);
    });
  });

  for (final dark in [false, true]) {
    testWidgets('card renders (dark: $dark)', (tester) async {
      await initializeDateFormatting('fr');
      tester.view.physicalSize = const Size(320, 600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      Future<void> pump(double? previous, double total) => tester.pumpWidget(
            TranslationProvider(
              child: MaterialApp(
                theme: dark
                    ? ThemeBuilder.getDarkTheme()
                    : ThemeBuilder.getLightTheme(),
                home: Scaffold(
                  body: MonthlyComparisonCard(
                    data: [
                      fillUp(2024, 5, 10, previous),
                      fillUp(2025, 5, 10, total),
                    ],
                    now: DateTime(2025, 6, 15),
                  ),
                ),
              ),
            ),
          );
      Color? colorOf(String text) =>
          tester.widget<Text>(find.text(text)).style?.color;

      await pump(120.5, 128.45);
      expect(find.text('Mai 2024'), findsOneWidget);
      expect(find.text('Mai 2025'), findsOneWidget);
      expect(find.text('120,50 €'), findsOneWidget);
      expect(find.text('128,45 €'), findsOneWidget);
      expect(
        colorOf('+6,6\u00A0%'),
        dark ? AppColorsDark.error : AppColorsLight.error,
      );

      await pump(100, 80);
      expect(
        colorOf('-20,0\u00A0%'),
        dark ? AppColorsDark.good : AppColorsLight.good,
      );

      await pump(100, 99.99);
      expect(find.text('0,0\u00A0%'), findsOneWidget);

      await pump(null, 80);
      expect(find.text('—'), findsOneWidget);
      expect(
        find.text(t.statistics.monthlyComparison.notEnoughData),
        findsOneWidget,
      );
    });
  }
}
