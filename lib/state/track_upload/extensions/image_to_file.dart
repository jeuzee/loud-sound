import 'dart:io';

import 'package:image_picker/image_picker.dart';

extension ImageToFile on Future<XFile?> {
  Future<File?> imageToFile() => then(
        (xFile) => xFile?.path,
  ).then((filePath) => filePath != null ? File(filePath) : null);
}