import 'package:flutter/material.dart';

@immutable
class AlbumKey {
  static const albumId = 'album_id';
  static const userId = 'uid';
  static const coverId = 'cover_id';
  static const createdAt = 'created_at';
  static const duration = 'duration';
  static const albumName = 'album_name';
  static const ownerName = 'owner_name';

  const AlbumKey._();
}