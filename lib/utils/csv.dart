import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:statisfuel/i18n/strings.g.dart';

/// The user closed the file picker.
class CsvCancelledException implements Exception {
  final String message;

  const CsvCancelledException(this.message);

  @override
  String toString() => message;
}

class CsvUtils {
  static Future<void> save(String content) async {
    final path = await FilePicker.platform.saveFile(
      dialogTitle: t.global.csv.saveTitle,
      fileName: 'exported_consumption.csv',
      type: FileType.custom,
      allowedExtensions: ['csv'],
      bytes: utf8.encode(content),
    );
    if (path == null) {
      throw CsvCancelledException(t.global.csv.exportCancelled);
    }
  }

  static Future<String> pick() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['csv'],
    );
    if (result == null) {
      throw CsvCancelledException(t.global.csv.importCancelled);
    }
    return decodeText(await File(result.files.single.path!).readAsBytes());
  }

  /// UTF-8, or the older encoding that Excel still uses on Windows.
  static String decodeText(List<int> bytes) {
    try {
      return utf8.decode(bytes);
    } on FormatException {
      return latin1.decode(bytes);
    }
  }
}
