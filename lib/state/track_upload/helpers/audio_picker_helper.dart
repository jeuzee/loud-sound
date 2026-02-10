import 'dart:io';

import 'package:file_picker/file_picker.dart';

class AudioPickerHelper {
  AudioPickerHelper._();

  static Future<File?> pickAudioFromFiles() async {
    // TODO: Figure out correct type and allowed extensions
    final FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['mp3', 'wav', 'aac'],
    );

    if (result == null || result.files.single.path == null) return null;

    return File(result.files.single.path!);
  }
}
