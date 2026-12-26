import 'dart:convert';

import 'package:statisfuel/collections/collections.dart';

/// Everything the app saves: the fill-ups, and the preferences (tiles of the
/// pages, charts, period, theme, language, formats).
class Profile {
  static const _app = 'Asek';

  /// The app was called StatisFuel before its first release.
  static const _readableApps = {_app, 'StatisFuel'};

  /// To increase when a previous version of the app could not read the file.
  static const _version = 1;

  final DateTime exportedAt;
  final List<Consumption> fillUps;

  /// As saved on the phone: a new setting is included without a change here.
  final Map<String, Object> preferences;

  const Profile({
    required this.exportedAt,
    required this.fillUps,
    required this.preferences,
  });

  String encode() => const JsonEncoder.withIndent('  ').convert({
        'app': _app,
        'version': _version,
        'exportedAt': exportedAt.toIso8601String(),
        'preferences': preferences,
        'fillUps': fillUps.map(_fillUpToJson).toList(),
      });

  /// Reads the whole file, so that nothing is replaced by a damaged one.
  /// Throws an [InvalidProfileException].
  factory Profile.decode(String text) {
    try {
      final json = jsonDecode(text) as Map<String, dynamic>;
      if (!_readableApps.contains(json['app'])) {
        throw const InvalidProfileException();
      }
      if ((json['version'] as int) > _version) {
        throw const InvalidProfileException(isNewer: true);
      }
      return Profile(
        exportedAt: DateTime.parse(json['exportedAt'] as String),
        fillUps: [
          for (final item in json['fillUps'] as List)
            _fillUpFromJson(item as Map<String, dynamic>),
        ],
        preferences: {
          for (final MapEntry(:key, :value)
              in (json['preferences'] as Map<String, dynamic>).entries)
            key: switch (value) {
              String() || bool() || int() || double() => value as Object,
              List() => value.cast<String>().toList(),
              _ => throw const InvalidProfileException(),
            },
        },
      );
    } on InvalidProfileException {
      rethrow;
    } catch (_) {
      throw const InvalidProfileException();
    }
  }

  static Map<String, dynamic> _fillUpToJson(Consumption item) => {
        'date': item.date.toIso8601String(),
        'totalPrice': item.totalPrice,
        'pricePerLiter': item.pricePerLiter,
        'liters': item.liters,
        'distance': item.distance,
        'mileage': item.mileage,
        if (item.isPartial) 'partial': true,
        if (item.location case final location?)
          'location': {
            'name': location.name,
            'street': location.street,
            'isoCountryCode': location.isoCountryCode,
            'country': location.country,
            'postalCode': location.postalCode,
            'administrativeArea': location.administrativeArea,
            'subAdministrativeArea': location.subAdministrativeArea,
            'locality': location.locality,
            'subLocality': location.subLocality,
            'thoroughfare': location.thoroughfare,
            'subThoroughfare': location.subThoroughfare,
            'latitude': location.latitude,
            'longitude': location.longitude,
          },
      };

  static Consumption _fillUpFromJson(Map<String, dynamic> json) {
    double? number(Map<String, dynamic> from, String key) =>
        (from[key] as num?)?.toDouble();
    final location = json['location'] as Map<String, dynamic>?;
    return Consumption(
      date: DateTime.parse(json['date'] as String),
      totalPrice: number(json, 'totalPrice'),
      pricePerLiter: number(json, 'pricePerLiter'),
      liters: number(json, 'liters'),
      distance: number(json, 'distance'),
      mileage: number(json, 'mileage'),
      isPartial: json['partial'] as bool? ?? false,
      location: location == null
          ? null
          : Location(
              name: location['name'] as String?,
              street: location['street'] as String?,
              isoCountryCode: location['isoCountryCode'] as String?,
              country: location['country'] as String?,
              postalCode: location['postalCode'] as String?,
              administrativeArea: location['administrativeArea'] as String?,
              subAdministrativeArea:
                  location['subAdministrativeArea'] as String?,
              locality: location['locality'] as String?,
              subLocality: location['subLocality'] as String?,
              thoroughfare: location['thoroughfare'] as String?,
              subThoroughfare: location['subThoroughfare'] as String?,
              latitude: number(location, 'latitude'),
              longitude: number(location, 'longitude'),
            ),
    );
  }
}

/// The file is not a profile, is damaged, or comes from a newer version.
class InvalidProfileException implements Exception {
  final bool isNewer;

  const InvalidProfileException({this.isNewer = false});
}
