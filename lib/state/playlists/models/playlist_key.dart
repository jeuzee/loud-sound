import 'package:flutter/material.dart';

@immutable
class PlaylistKey {
  static const playlistId = 'playlist_id';
  static const userId = 'uid';
  static const coverId = 'cover_id';
  static const playlistName = 'playlist_name';
  static const ownerName = 'owner_name';
  static const duration = 'duration';
  static const playlistType = 'playlist_type';
  static const isPrivate = 'is_private';
  static const createdAt = 'created_at';

  const PlaylistKey._();
}