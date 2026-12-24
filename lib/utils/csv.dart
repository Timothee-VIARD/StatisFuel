import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:csv/csv.dart';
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
  static Future<void> exportToCsv(List<List<dynamic>> data) async {
    try {
      String csv = const ListToCsvConverter().convert(data);

      Uint8List bytes = Uint8List.fromList(utf8.encode(csv));

      String? outputFile = await FilePicker.platform.saveFile(
        dialogTitle: t.global.csv.saveTitle,
        fileName: 'exported_consumption.csv',
        type: FileType.custom,
        allowedExtensions: ['csv'],
        bytes: bytes,
      );

      if (outputFile == null) {
        throw CsvCancelledException(t.global.csv.exportCancelled);
      }
    } catch (e) {
      rethrow;
    }
  }

  static Future<List<List<dynamic>>> importFromCsv() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['csv'],
      );

      if (result != null) {
        File file = File(result.files.single.path!);
        final input = file.openRead();
        final fields = await input
            .transform(utf8.decoder)
            .transform(const CsvToListConverter())
            .toList()
            .then(
              (rows) => rows
                  .map(
                    (row) => row.map((cell) {
                      if (cell is String && (cell.isEmpty || cell == 'null')) {
                        return null;
                      }
                      return cell;
                    }).toList(),
                  )
                  .toList(),
            );
        return fields;
      } else {
        throw CsvCancelledException(t.global.csv.importCancelled);
      }
    } catch (e) {
      rethrow;
    }
  }
}
