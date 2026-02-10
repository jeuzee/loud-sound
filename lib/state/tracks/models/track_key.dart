import 'package:flutter/material.dart';

@immutable
class TrackKey {
  static const trackId = 'track_id';
  static const userId = 'uid';
  static const albumId = 'album_id';
  static const playlistId = 'playlist_id';
  static const ownerName = 'owner_name';
  static const coverId = 'cover_id';
  static const fileName = 'file_name';
  static const trackName = 'track_name';
  static const trackDescription = 'track_description';
  static const fileType = 'file_type';
  static const trackSettings = 'track_settings';
  static const createdAt = 'created_at';
  static const streams = 'streams';
  static const duration = 'duration';
  static const fileUrl = 'file_url';
  static const fileStorageId = 'file_storage_id';

  const TrackKey._();
}