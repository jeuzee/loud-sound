import 'dart:io';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'selected_cover_provider.g.dart';

@riverpod
class SelectedCover extends _$SelectedCover {
  @override
  File? build() => null;

  void set(File file) => state = file;

  void clear() => state = null;
}
