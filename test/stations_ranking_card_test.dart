import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/statistics/cards/stations_ranking_card.dart';
import 'package:statisfuel/theme/theme_builder.dart';

/// Each [place] is a different station.
Consumption fillUp(int place, double? price, {int month = 5}) => Consumption(
      date: DateTime(2026, month, 10),
      pricePerLiter: price,
      location: Location(
        street: '$place rue de la Longue Avenue du Général',
        locality: 'Ville',
        latitude: 48.0 + place / 10,
        longitude: 2.35,
      ),
    );

void main() {
  List<int> places(List<RankedStation> ranking) => [
        for (final item in ranking)
          int.parse(item.station.address.split(' ').first),
      ];

  group('rankStations', () {
    test('sorts the stations by average price', () {
      final ranking = rankStations([
        fillUp(1, 1.6),
        fillUp(1, 2),
        fillUp(2, 1.75),
        fillUp(3, 1.9),
      ]);
      expect(places(ranking), [2, 1, 3]);
      expect(ranking[1].price, closeTo(1.8, 1e-9));
    });

    test('ignores the stations without price and the older fill-ups', () {
      final ranking = rankStations(
        [
          fillUp(1, 1.9),
          fillUp(1, 1, month: 1),
          fillUp(2, null),
          fillUp(3, 1.8),
          fillUp(4, 1.2, month: 1),
        ],
        from: DateTime(2026, 3),
      );
      expect(places(ranking), [3, 1]);
      expect(ranking.last.price, 1.9);
    });

    test('the most used station wins a tie', () {
      final ranking =
          rankStations([fillUp(1, 1.5), fillUp(2, 1.5), fillUp(2, 1.5)]);
      expect(places(ranking), [2, 1]);
    });
  });

  for (final dark in [false, true]) {
    testWidgets('card renders (dark: $dark)', (tester) async {
      tester.view.physicalSize = const Size(320, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      Future<void> pump(List<Consumption> data) => tester.pumpWidget(
            TranslationProvider(
              child: MaterialApp(
                theme: dark
                    ? ThemeBuilder.getDarkTheme()
                    : ThemeBuilder.getLightTheme(),
                home: Scaffold(body: StationsRankingCard(data: data)),
              ),
            ),
          );

      await pump([
        fillUp(1, 1.7),
        for (var place = 1; place <= 7; place++)
          fillUp(place, 1.7 + place / 10),
      ]);
      expect(find.text('1,750 €/L'), findsOneWidget);
      expect(find.text('2 pleins'), findsOneWidget);
      expect(find.text('1 plein'), findsNWidgets(4));

      final texts = t.statistics.stationsRanking;
      await tester.tap(find.text(texts.showAll(count: 7)));
      await tester.pumpAndSettle();
      expect(find.text('1 plein'), findsNWidgets(6));
      await tester.tap(find.text(texts.showLess));
      await tester.pumpAndSettle();
      expect(find.text('1 plein'), findsNWidgets(4));

      await pump([fillUp(1, 1.7)]);
      expect(find.text(texts.notEnoughData), findsOneWidget);
    });
  }
}
