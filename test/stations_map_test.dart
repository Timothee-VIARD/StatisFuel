import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/statistics/cards/stations_map_card.dart';
import 'package:statisfuel/pages/statistics/stations/station_map.dart';
import 'package:statisfuel/pages/statistics/stations/stations.dart';
import 'package:statisfuel/pages/statistics/stations/stations_map_page.dart';
import 'package:statisfuel/theme/theme_builder.dart';

Consumption fillUp(
  int month,
  double? latitude, {
  double? longitude = 2.35,
  String? street = '1 rue A',
  double? pricePerLiter = 1.7,
}) =>
    Consumption(
      date: DateTime(2026, month, 10),
      pricePerLiter: pricePerLiter,
      location: Location(
        street: street,
        locality: 'Paris',
        latitude: latitude,
        longitude: longitude,
      ),
    );

/// Two fill-ups at the first station, about 100 m apart, one at the second.
List<Consumption> sampleData() => [
      fillUp(3, 48.8509, pricePerLiter: 1.9),
      fillUp(2, 48.88, street: '2 rue B'),
      fillUp(1, 48.85),
    ];

/// How the tiles answer, changed during a test.
class FakeTiles {
  Object? error;
  bool isStuck = false;

  /// Half of the tiles are available despite [error], as with an incomplete
  /// cache.
  bool isPartial = false;
  int created = 0;

  TileProvider call() {
    created++;
    return _FakeTileProvider(this);
  }
}

class _FakeTileProvider extends TileProvider {
  final FakeTiles tiles;

  _FakeTileProvider(this.tiles);

  @override
  ImageProvider getImage(TileCoordinates coordinates, TileLayer options) =>
      _FakeTile(tiles, isSaved: (coordinates.x + coordinates.y).isEven);
}

class _FakeTile extends ImageProvider<_FakeTile> {
  static late ui.Image image;

  final FakeTiles tiles;
  final bool isSaved;

  _FakeTile(this.tiles, {required this.isSaved});

  @override
  Future<_FakeTile> obtainKey(ImageConfiguration configuration) =>
      Future.value(this);

  @override
  ImageStreamCompleter loadImage(_FakeTile key, ImageDecoderCallback decode) =>
      OneFrameImageStreamCompleter(_load());

  Future<ImageInfo> _load() async {
    if (tiles.isStuck) {
      return Completer<ImageInfo>().future;
    }
    if (tiles.error != null && !(tiles.isPartial && isSaved)) {
      throw tiles.error!;
    }
    return ImageInfo(image: image.clone());
  }
}

void main() {
  setUpAll(() async {
    final font = ByteData.sublistView(
      File('assets/fonts/Roboto-Bold.ttf').readAsBytesSync(),
    );
    for (final family in ['Roboto', 'Roboto Medium']) {
      await (FontLoader(family)..addFont(Future.value(font))).load();
    }
    final recorder = ui.PictureRecorder();
    Canvas(recorder).drawColor(Colors.green, BlendMode.src);
    _FakeTile.image = await recorder.endRecording().toImage(256, 256);
  });

  group('stationsOf', () {
    test('groups the close fill-ups, the most used station first', () {
      final stations = stationsOf(sampleData());
      expect(stations, hasLength(2));
      expect(stations.first.fillUps, hasLength(2));
      expect(stations.first.address, '1 rue A, Paris');
      expect(stations.first.position.latitude, closeTo(48.85045, 1e-6));
      expect(stations.first.averagePricePerLiter, closeTo(1.8, 1e-9));
      expect(stations.first.lastDate, DateTime(2026, 3, 10));
      expect(stations.last.address, '2 rue B, Paris');
    });

    test('ignores unusable positions and fill-ups before the period', () {
      expect(
        stationsOf(
          [
            fillUp(3, null),
            fillUp(3, 48.8, longitude: null),
            fillUp(3, 120),
            fillUp(3, double.nan),
            Consumption(date: DateTime(2026, 3, 10)),
            fillUp(1, 48.85),
          ],
          from: DateTime(2026, 2),
        ),
        isEmpty,
      );
    });

    test('keeps the last known address, handles unknown prices', () {
      final station = stationsOf([
        Consumption(
          date: DateTime(2026, 4, 10),
          location: Location(latitude: 48.85, longitude: 2.35),
        ),
        fillUp(3, 48.85, pricePerLiter: null),
      ]).single;
      expect(station.address, '1 rue A, Paris');
      expect(station.averagePricePerLiter, isNull);
    });
  });

  /// Also waits for the delay before the message.
  Future<void> settle(WidgetTester tester) async {
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
  }

  Future<void> pumpCard(
    WidgetTester tester,
    FakeTiles tiles, {
    List<Consumption>? data,
    Size size = const Size(360, 760),
    bool dark = false,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          theme:
              dark ? ThemeBuilder.getDarkTheme() : ThemeBuilder.getLightTheme(),
          home: Scaffold(
            body: StationsMapCard(
              data: data ?? sampleData(),
              tileProvider: tiles.call,
            ),
          ),
        ),
      ),
    );
    await settle(tester);
  }

  final offline = find.text(t.statistics.stationsMap.offline);
  final banner = find.text(t.statistics.stationsMap.partiallyOffline);
  final map = find.byType(FlutterMap);

  for (final dark in [false, true]) {
    testWidgets(
        'opens in full screen, with the details of a station '
        '(dark: $dark)', (tester) async {
      await pumpCard(tester, FakeTiles(), dark: dark);
      expect(map, findsOneWidget);
      expect(offline, findsNothing);
      expect(find.text('© OpenStreetMap'), findsOneWidget);

      await tester.tap(find.byType(StationMap));
      await settle(tester);
      expect(find.byType(StationsMapPage), findsOneWidget);

      await tester.tap(find.text('2'));
      await settle(tester);
      expect(find.text('1 rue A, Paris'), findsOneWidget);
      expect(find.text('1,800 €/L'), findsOneWidget);
      // Its pin is still on the map, now smaller.
      expect(
        tester.getRect(map).contains(tester.getCenter(find.text('2').first)),
        isTrue,
      );
      expect(find.text('10/03/2026'), findsOneWidget);

      // Elsewhere on the map.
      await tester.tapAt(tester.getTopLeft(map) + const Offset(10, 10));
      await tester.pump(const Duration(seconds: 1));
      await settle(tester);
      expect(find.text('1 rue A, Paris'), findsNothing);
    });
  }

  testWidgets('offline: a message replaces the map, until a retry',
      (tester) async {
    final tiles = FakeTiles()..error = const SocketException('offline');
    await pumpCard(tester, tiles);
    expect(offline, findsOneWidget);
    expect(map, findsNothing);

    await tester.tap(find.text(t.statistics.stationsMap.retry));
    await settle(tester);
    expect(offline, findsOneWidget);
    expect(find.byType(StationsMapPage), findsNothing);

    tiles.error = null;
    await tester.tap(find.text(t.statistics.stationsMap.retry));
    await settle(tester);
    expect(offline, findsNothing);
    expect(map, findsOneWidget);
  });

  testWidgets('offline: tries again when the app is resumed', (tester) async {
    final tiles = FakeTiles()..error = const SocketException('offline');
    await pumpCard(tester, tiles);
    expect(offline, findsOneWidget);

    tiles.error = null;
    tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await settle(tester);
    expect(map, findsOneWidget);
    expect(offline, findsNothing);
  });

  testWidgets('a connection without answer is handled as offline',
      (tester) async {
    await pumpCard(tester, FakeTiles()..isStuck = true);
    expect(map, findsOneWidget);
    await tester.pump(const Duration(seconds: 16));
    await settle(tester);
    expect(offline, findsOneWidget);
    expect(map, findsNothing);
  });

  testWidgets('offline with some saved tiles: keeps the map', (tester) async {
    await pumpCard(
      tester,
      FakeTiles()
        ..error = const SocketException('offline')
        ..isPartial = true,
    );
    expect(map, findsOneWidget);
    expect(banner, findsOneWidget);
    expect(offline, findsNothing);
  });

  testWidgets('an error of the server is not called offline', (tester) async {
    await pumpCard(
      tester,
      FakeTiles()
        ..error = NetworkImageLoadException(
          statusCode: 503,
          uri: Uri.parse('https://example.com'),
        ),
    );
    expect(offline, findsNothing);
    expect(find.text(t.statistics.stationsMap.unavailable), findsOneWidget);
  });

  testWidgets('other stations: the map is created again', (tester) async {
    final tiles = FakeTiles();
    await pumpCard(tester, tiles);
    final created = tiles.created;
    await pumpCard(tester, tiles);
    expect(tiles.created, created);
    await pumpCard(tester, tiles, data: [fillUp(1, 43.6)]);
    expect(tiles.created, created + 1);
    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('no position: no map', (tester) async {
    await pumpCard(tester, FakeTiles(), data: [fillUp(1, null)]);
    expect(map, findsNothing);
    expect(find.text(t.statistics.stationsMap.empty), findsOneWidget);
  });

  testWidgets('the message fits a narrow screen with large texts',
      (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await pumpCard(
      tester,
      FakeTiles()..error = const SocketException('offline'),
      size: const Size(320, 600),
    );
    expect(tester.takeException(), isNull);
  });
}
