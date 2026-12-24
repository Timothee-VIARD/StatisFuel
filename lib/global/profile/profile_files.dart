import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';

/// Profile files, in the folder chosen by the user.
class ProfileFiles {
  /// False when the user cancels.
  Future<bool> save(String name, String content) async {
    final path = await FilePicker.platform.saveFile(
      fileName: name,
      type: FileType.custom,
      allowedExtensions: ['json'],
      bytes: utf8.encode(content),
    );
    return path != null;
  }

  /// Null when the user cancels.
  Future<String?> pick() async {
    // Any type: Android hides the JSON files of some apps otherwise.
    final result = await FilePicker.platform.pickFiles();
    final path = result?.files.single.path;
    if (path == null) {
      return null;
    }
    // A file that is not text is then refused as a profile.
    return utf8.decode(await File(path).readAsBytes(), allowMalformed: true);
  }
}
