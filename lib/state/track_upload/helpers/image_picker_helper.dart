import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:loud_sound/state/track_upload/extensions/image_to_file.dart';

class ImagePickerHelper {
  static final ImagePicker _imagePicker = ImagePicker();

  static Future<File?> pickImageFromGallery() =>
      _imagePicker.pickImage(source: ImageSource.gallery).imageToFile();

  static Future<File?> pickImageFromCamera() =>
      _imagePicker.pickImage(source: ImageSource.camera).imageToFile();
}
