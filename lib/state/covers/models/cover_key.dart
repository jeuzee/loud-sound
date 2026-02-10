import 'package:flutter/material.dart';

@immutable
class CoverKey {
  static const coverId = 'cover_id';
  static const userId = 'uid';
  static const createdAt = 'created_at';
  static const thumbnailUrl = 'thumbnail_url';
  static const fileUrl = 'file_url';
  static const fileType = 'file_type';
  static const fileName = 'file_name';
  static const aspectRatio = 'aspect_ratio';
  static const thumbnailStorageId = 'thumbnail_storage_id';
  static const originalFileStorageId = 'original_file_storage_id';
  static const isDefault = 'is_default';
  static const coverType = 'cover_type';

  const CoverKey._();
}