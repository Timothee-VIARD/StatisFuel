import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/region/app_formats.dart';

enum FillUpField { totalPrice, liters, pricePerLiter, distance, mileage }

/// Values of the fill-up form, completed while the user types:
///
/// - with two of the total price, the volume and the price per liter, the
///   third one is computed;
/// - with the previous mileage, the distance gives the mileage, and the
///   mileage gives the distance.
///
/// A value entered by the user is never replaced.
class FillUpCalculator {
  final Map<FillUpField, double> _values = {};
  final Set<FillUpField> _computed = {};

  /// Mileage of the fill-up before this one, when known.
  double? previousMileage;

  static const _amounts = {
    FillUpField.totalPrice,
    FillUpField.liters,
    FillUpField.pricePerLiter,
  };

  FillUpCalculator([Consumption? consumption]) {
    _set(FillUpField.totalPrice, consumption?.totalPrice);
    _set(FillUpField.liters, consumption?.liters);
    _set(FillUpField.pricePerLiter, consumption?.pricePerLiter);
    _set(FillUpField.distance, consumption?.distance);
    _set(FillUpField.mileage, consumption?.mileage);
  }

  double? operator [](FillUpField field) => _values[field];

  bool isComputed(FillUpField field) => _computed.contains(field);

  bool get isEmpty => _values.isEmpty;

  double? get litersPer100km =>
      _ratio(this[FillUpField.liters], this[FillUpField.distance], 100);

  double? get costPerKm =>
      _ratio(this[FillUpField.totalPrice], this[FillUpField.distance]);

  /// The user typed [value] (null: cleared) in [field].
  void edit(FillUpField field, double? value) {
    _computed.remove(field);
    _set(field, value);
    if (_amounts.contains(field)) {
      _computeAmounts(field);
    } else {
      _computeTrip(field);
    }
  }

  /// Computes the distance or the mileage again, after a change of
  /// [previousMileage].
  void refreshTrip() {
    for (final field in [FillUpField.distance, FillUpField.mileage]) {
      if (_values.containsKey(field) && !isComputed(field)) {
        _computeTrip(field);
      }
    }
  }

  void _computeAmounts(FillUpField edited) {
    _clearComputed(_amounts);
    final missing =
        _amounts.where((field) => !_values.containsKey(field)).toList();
    // A field that was just cleared is not filled again.
    if (missing.length != 1 || missing.single == edited) {
      return;
    }
    final total = this[FillUpField.totalPrice];
    final liters = this[FillUpField.liters];
    final price = this[FillUpField.pricePerLiter];
    _compute(
      missing.single,
      switch (missing.single) {
        FillUpField.totalPrice => _rounded(liters! * price!, 2),
        FillUpField.liters => _rounded(_ratio(total, price), 2),
        _ => _rounded(_ratio(total, liters), 3),
      },
    );
  }

  void _computeTrip(FillUpField edited) {
    final other = edited == FillUpField.distance
        ? FillUpField.mileage
        : FillUpField.distance;
    _clearComputed({other});
    final value = this[edited];
    final previous = previousMileage;
    if (_values.containsKey(other) || value == null || previous == null) {
      return;
    }
    _compute(
      other,
      _rounded(
        edited == FillUpField.distance ? previous + value : value - previous,
        1,
      ),
    );
  }

  void _clearComputed(Set<FillUpField> fields) {
    for (final field in fields.where(isComputed).toList()) {
      _computed.remove(field);
      _values.remove(field);
    }
  }

  void _compute(FillUpField field, double? value) {
    if (value != null && value > 0) {
      _values[field] = value;
      _computed.add(field);
    }
  }

  void _set(FillUpField field, double? value) {
    if (value == null) {
      _values.remove(field);
    } else {
      _values[field] = value;
    }
  }

  static double? _ratio(double? a, double? b, [double factor = 1]) =>
      a == null || b == null || a <= 0 || b <= 0 ? null : a / b * factor;

  static double? _rounded(double? value, int decimals) =>
      value == null ? null : double.parse(value.toStringAsFixed(decimals));
}

/// Last known mileage before [date], without the fill-up [excludedId].
double? previousMileageOf(
  List<Consumption> data,
  DateTime date, {
  int? excludedId,
}) {
  Consumption? previous;
  for (final consumption in data) {
    if (consumption.id != excludedId &&
        consumption.mileage != null &&
        consumption.date.isBefore(date) &&
        (previous == null || consumption.date.isAfter(previous.date))) {
      previous = consumption;
    }
  }
  return previous?.mileage;
}

/// Number typed by the user, with a comma or a point; null when invalid.
double? parseNumber(String text) =>
    double.tryParse(text.trim().replaceAll(',', '.'));

/// Full precision, so that saving a fill-up again never changes it.
String formatNumber(double? value) => value == null
    ? ''
    : value.toString().replaceFirst(RegExp(r'\.0$'), '').replaceFirst('.', AppFormats.number('0').symbols.DECIMAL_SEP);
