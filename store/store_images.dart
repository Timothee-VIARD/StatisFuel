// Draws the images of the Play Store listing, with the real pages of the app
// and invented fill-ups. Run: flutter test store/store_images.dart
// ignore_for_file: invalid_use_of_visible_for_testing_member
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/app_logo.dart';
import 'package:statisfuel/global/fill_up_form/fill_up_calculator.dart';
import 'package:statisfuel/global/profile/profile_files.dart';
import 'package:statisfuel/global/region/cubit/region_cubit.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/main.dart';
import 'package:statisfuel/pages/statistics/charts/stat_chart.dart';
import 'package:statisfuel/repositories/consumption/implementation.dart';

/// Texts of the images. [taglines] follow the order of [_shots].
typedef Listing = ({
  String folder,
  String slogan,
  List<String> cities,
  List<String> taglines,
});

const Map<AppLocale, Listing> _listings = {
  AppLocale.fr: (
    folder: 'fr-FR',
    slogan: 'Votre carnet de carburant',
    cities: ['Rennes', 'Nantes', 'Vannes'],
    taglines: [
      'Votre consommation en un coup d’œil',
      'Deux valeurs saisies, la troisième calculée',
      'Suivez l’évolution mois après mois',
      'Tous vos pleins au même endroit',
      'Un tableau\u00A0de\u00A0bord à votre goût',
      'Aussi en thème sombre',
    ],
  ),
  AppLocale.en: (
    folder: 'en-US',
    slogan: 'Your fuel log',
    cities: ['Dublin', 'Cork', 'Galway'],
    taglines: [
      'Your fuel consumption at a glance',
      'Enter two values, the\u00A0third is calculated',
      'Follow the changes month after month',
      'All your fill-ups in one place',
      'A dashboard that suits you',
      'Also in a dark theme',
    ],
  ),
};

/// What to do in the app, opened on the dashboard, before each image.
final List<(String, Future<void> Function(WidgetTester tester))> _shots = [
  ('1_dashboard', (tester) async {}),
  (
    '2_fill_up',
    (tester) async {
      final button = find.byIcon(Icons.add);
      await tester.ensureVisible(button);
      await tester.pumpAndSettle();
      await tester.tap(button);
      await tester.pumpAndSettle();
      for (final (field, value) in [
        (FillUpField.totalPrice, '61.20'),
        (FillUpField.liters, '36'),
        (FillUpField.distance, '612'),
      ]) {
        await tester.enterText(
          find.byKey(ValueKey(field)),
          LocaleSettings.currentLocale == AppLocale.en
              ? value
              : value.replaceFirst('.', ','),
        );
      }
      FocusManager.instance.primaryFocus?.unfocus();
    }
  ),
  (
    '3_statistics',
    (tester) async {
      await tester.tap(find.text(t.statistics.title));
      await tester.pumpAndSettle();
      await Scrollable.ensureVisible(
        tester.element(find.byType(StatChart).first),
      );
    }
  ),
  ('4_history', (tester) => tester.tap(find.text(t.history.title))),
  (
    '5_customize',
    (tester) => tester.longPress(find.text(t.dashboard.averageConsumption)),
  ),
  ('6_dark', (tester) async {}),
];

const _brand = Color(0xFF207FD3);
const _brandDark = Color(0xFF12528F);
const _titleFont = 'MPLUSRounded1c';

void main() {
  setUpAll(() async {
    await initializeDateFormatting();
    final icons = '${Platform.environment['FLUTTER_ROOT']}'
        '/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf';
    for (final (family, paths) in [
      (
        'Roboto',
        ['assets/fonts/Roboto-Regular.ttf', 'assets/fonts/Roboto-Bold.ttf']
      ),
      ('Roboto Medium', ['assets/fonts/Roboto-Bold.ttf']),
      (_titleFont, ['assets/fonts/MPLUSRounded1c-Bold.ttf']),
      ('MaterialIcons', [icons]),
    ]) {
      final loader = FontLoader(family);
      for (final path in paths) {
        final bytes = File(path).readAsBytesSync();
        loader.addFont(Future.value(ByteData.sublistView(bytes)));
      }
      await loader.load();
    }
  });

  for (final MapEntry(key: language, value: listing) in _listings.entries) {
    testWidgets(listing.folder, (tester) async {
      debugDisableShadows = false;
      GetIt.I.registerSingleton<ConsumptionRepository>(
        _DemoRepository(listing.cities),
      );
      GetIt.I.registerSingleton<ProfileFiles>(ProfileFiles());
      // The location service of the phone is off.
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('flutter.baseflow.com/geolocator'),
        (call) async => call.method == 'checkPermission' ? 0 : false,
      );
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      for (final (index, (name, prepare)) in _shots.indexed) {
        SharedPreferences.setMockInitialValues({
          'language': language.name,
          'currency': 'eur',
          'dashboard_period': 'oneYear',
          'theme_mode': name == '6_dark' ? 'dark' : 'light',
        });
        SharedPreferences.resetStatic();
        final region = RegionCubit(await SharedPreferences.getInstance());
        await _show(
          tester,
          const Size(1080, 1920),
          _Screenshot(
            key: ValueKey(name),
            tagline: listing.taglines[index],
            isDark: name == '6_dark',
            app: TranslationProvider(child: MyApp(regionCubit: region)),
          ),
        );
        await prepare(tester);
        await tester.pumpAndSettle();
        await _save(tester, '${listing.folder}/$name.png');
        await tester.pumpWidget(const SizedBox());
        await region.close();
      }

      await _show(
        tester,
        const Size(1024, 500),
        _FeatureGraphic(slogan: listing.slogan),
      );
      await _save(tester, '${listing.folder}/feature_graphic.png');
      await GetIt.I.reset();
      debugDisableShadows = true;
    });
  }
}

Future<void> _show(WidgetTester tester, Size size, Widget child) async {
  tester.view.physicalSize = size;
  await tester.pumpWidget(
    Directionality(
      textDirection: TextDirection.ltr,
      child: RepaintBoundary(key: const ValueKey('image'), child: child),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _save(WidgetTester tester, String path) => tester.runAsync(
      () async {
        final boundary = tester.renderObject<RenderRepaintBoundary>(
          find.byKey(const ValueKey('image')),
        );
        final image = await boundary.toImage();
        final pixels = await image.toByteData();
        File('store/listing/$path').writeAsBytesSync(
          _encodePng(
            image.width,
            image.height,
            pixels!.buffer.asUint8List(),
          ),
        );
        image.dispose();
      },
    );

/// [text] on two lines of about the same length, or on one when it is short.
String _balanced(String text) {
  if (text.length <= 24) {
    return text;
  }
  final spaces = [
    for (final space in ' '.allMatches(text)) space.start,
  ]..sort(
      (a, b) =>
          (a - text.length / 2).abs().compareTo((b - text.length / 2).abs()),
    );
  return text.replaceRange(spaces.first, spaces.first + 1, '\n');
}

class _Screenshot extends StatelessWidget {
  final String tagline;
  final bool isDark;
  final Widget app;

  const _Screenshot({
    super.key,
    required this.tagline,
    required this.isDark,
    required this.app,
  });

  /// Screen of a common phone, with its status and navigation bars.
  static const _screen = Size(411, 890);
  static const _bars = EdgeInsets.only(top: 32, bottom: 20);

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [_brand, _brandDark],
        ),
      ),
      child: Column(
        children: [
          // Less than 20 % of the image, as advised by Google.
          SizedBox(
            height: 290,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Text(
                  _balanced(tagline),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: _titleFont,
                    fontSize: 66,
                    height: 1.25,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 60),
              child: FittedBox(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: SizedBox.fromSize(
                    size: _screen,
                    child: MediaQuery(
                      data: const MediaQueryData(
                        size: _screen,
                        devicePixelRatio: 2,
                        padding: _bars,
                        viewPadding: _bars,
                      ),
                      child: Stack(
                        children: [
                          app,
                          _SystemBars(
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Neutral bars of the phone: no operator nor notification, full battery.
class _SystemBars extends StatelessWidget {
  final Color color;

  const _SystemBars({required this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(26, 9, 24, 8),
      child: Column(
        children: [
          Row(
            spacing: 3,
            children: [
              Text(
                '12:00',
                style: TextStyle(
                  fontFamily: 'Roboto',
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
              ),
              const Spacer(),
              for (final icon in [
                Icons.wifi,
                Icons.signal_cellular_alt,
                Icons.battery_full,
              ])
                Icon(icon, size: 16, color: color),
            ],
          ),
          const Spacer(),
          Container(
            width: 120,
            height: 4,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureGraphic extends StatelessWidget {
  final String slogan;

  const _FeatureGraphic({required this.slogan});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _LiquidPainter(),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 70),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 30,
              children: [
                Theme(
                  data: ThemeData(
                    colorScheme: const ColorScheme.light(primary: Colors.white),
                  ),
                  child: const AppLogo(height: 150),
                ),
                const Text(
                  'Asek',
                  style: TextStyle(
                    fontFamily: _titleFont,
                    fontSize: 130,
                    height: 1.1,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              slogan,
              style: const TextStyle(
                fontFamily: _titleFont,
                fontSize: 42,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Blue background with a little fuel at the bottom, as in the logo.
class _LiquidPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final area = Offset.zero & size;
    canvas.drawRect(
      area,
      Paint()
        ..shader = ui.Gradient.linear(
          area.topLeft,
          area.bottomRight,
          [_brand, _brandDark],
        ),
    );
    for (final (top, shift, color) in [
      (395.0, 1.4, const Color(0xFF5AA9F0)),
      (420.0, 0.0, const Color(0xFFFFB52E)),
    ]) {
      final wave = Path()..moveTo(0, size.height);
      for (var x = 0.0; x <= size.width; x += 4) {
        wave.lineTo(x, top + 20 * sin(x / size.width * 2 * pi + shift));
      }
      wave
        ..lineTo(size.width, size.height)
        ..close();
      canvas.drawPath(wave, Paint()..color = color);
    }
  }

  @override
  bool shouldRepaint(_LiquidPainter oldDelegate) => false;
}

/// Two years of believable fill-ups, always the same, up to a few days ago.
class _DemoRepository implements ConsumptionRepository {
  final List<Consumption> _data;

  _DemoRepository(List<String> cities) : _data = _build(cities);

  static List<Consumption> _build(List<String> cities) {
    final random = Random(7);
    final now = DateTime.now();
    var date = DateTime(now.year, now.month, now.day - 3, 18, 30);
    var mileage = 48210.0;
    final data = <Consumption>[];
    for (var i = 0; i < 44; i++) {
      final distance = 540.0 + random.nextInt(140);
      // More in winter.
      final winter = cos((date.month - 1) / 12 * 2 * pi);
      final consumption =
          i == 0 ? 5.6 : 5.9 + 0.35 * winter + random.nextDouble() * 0.5;
      final price = 1.72 + 0.07 * sin(i / 6) + random.nextInt(30) / 1000;
      final liters = (distance * consumption).round() / 100;
      data.add(
        Consumption(
          id: 100 - i,
          date: date,
          totalPrice: (liters * price * 100).round() / 100,
          pricePerLiter: (price * 1000).round() / 1000,
          liters: liters,
          distance: distance,
          mileage: mileage,
          location: Location(locality: cities[i % cities.length]),
        ),
      );
      mileage -= distance;
      date = date.subtract(Duration(days: 13 + random.nextInt(7)));
    }
    return data;
  }

  Iterable<Consumption> _since(DateTime start) =>
      _data.where((c) => !c.date.isBefore(start));

  static double _sum(Iterable<double?> values) =>
      values.fold(0, (sum, value) => sum + value!);

  double _average(DateTime start, double? Function(Consumption c) valueOf) =>
      _sum(_since(start).map(valueOf)) / _since(start).length;

  @override
  Future<List<Consumption>> getConsumptions() async => [..._data];

  @override
  Future<Consumption?> getLastConsumption() async => _data.first;

  @override
  Future<double?> getAverageConsumption({
    required DateTime startDate,
    DateTime? endDate,
  }) async =>
      _average(startDate, (c) => c.litersPer100km);

  @override
  Future<double?> getAverageCostPerKm({
    required DateTime startDate,
    DateTime? endDate,
  }) async =>
      _average(startDate, (c) => c.costPerKm);

  @override
  Future<double> getAverageDistance({
    required DateTime startDate,
    DateTime? endDate,
  }) async =>
      _average(startDate, (c) => c.distance);

  @override
  Future<double> getTotalDistance({
    required DateTime startDate,
    DateTime? endDate,
  }) async =>
      _sum(_since(startDate).map((c) => c.distance));

  @override
  Future<double> getTotalCost({
    required DateTime startDate,
    DateTime? endDate,
  }) async =>
      _sum(_since(startDate).map((c) => c.totalPrice));

  @override
  Future<int> getTotalFillUps({
    required DateTime startDate,
    DateTime? endDate,
  }) async =>
      _since(startDate).length;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// 24-bit PNG: the Play Store refuses a transparency channel, which Flutter
/// always writes.
Uint8List _encodePng(int width, int height, Uint8List rgba) {
  final rows = BytesBuilder(copy: false);
  for (var y = 0; y < height; y++) {
    // Each line starts with its filter: the difference with the line above.
    final row = Uint8List(1 + width * 3)..[0] = 2;
    for (var x = 0; x < width; x++) {
      for (var c = 0; c < 3; c++) {
        final i = (y * width + x) * 4 + c;
        final above = y == 0 ? 0 : rgba[i - width * 4];
        row[1 + x * 3 + c] = rgba[i] - above;
      }
    }
    rows.add(row);
  }

  final png = BytesBuilder()
    ..add([0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A]);
  void chunk(String type, List<int> data) {
    final body = [...type.codeUnits, ...data];
    png
      ..add(_uint32(data.length))
      ..add(body)
      ..add(_uint32(_crc(body)));
  }

  chunk('IHDR', [..._uint32(width), ..._uint32(height), 8, 2, 0, 0, 0]);
  chunk('IDAT', ZLibCodec(level: 9).encode(rows.takeBytes()));
  chunk('IEND', const []);
  return png.takeBytes();
}

List<int> _uint32(int value) =>
    (ByteData(4)..setUint32(0, value)).buffer.asUint8List();

int _crc(List<int> data) {
  var crc = 0xFFFFFFFF;
  for (final byte in data) {
    crc ^= byte;
    for (var i = 0; i < 8; i++) {
      crc = crc.isOdd ? (crc >> 1) ^ 0xEDB88320 : crc >> 1;
    }
  }
  return crc ^ 0xFFFFFFFF;
}
