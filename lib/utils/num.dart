import 'package:intl/intl.dart';
import 'package:statisfuel/global/region/app_formats.dart';

extension NumExtensions on num? {
  String toFormattedString({String? unit, NumberFormat? format}) {
    final value = this;
    if (value is double) {
      final formatted = (format ?? AppFormats.number('#,##0.00')).format(value);
      return unit != null ? AppFormats.withUnit(formatted, unit) : formatted;
    }
    return unit != null ? '${value ?? "-"} $unit' : value.toString();
  }
}
