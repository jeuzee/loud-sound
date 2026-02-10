import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/constants/supabase_constants.dart';
import 'package:loud_sound/state/track_settings/models/track_setting.dart';
import 'package:loud_sound/state/track_upload/models/file_type.dart';
import 'package:loud_sound/state/tracks/models/track.dart';
import 'package:loud_sound/typedef/album_id.dart';
import 'package:loud_sound/typedef/cover_id.dart';
import 'package:loud_sound/typedef/is_loading.dart';
import 'package:loud_sound/typedef/user_id.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

part 'track_upload_provider.g.dart';

@riverpod
class TrackUpload extends _$TrackUpload {
  @override
  IsLoading build() => false;

  set isLoading(IsLoading value) => state = value;

  Future<bool> upload({
    required File file,
    required String trackName,
    required String trackDescription,
    required CoverId coverId,
    required Map<TrackSetting, bool> trackSettings,
    required UserId userId,
    required String ownerName,
    AlbumId? albumId,
  }) async {
    isLoading = true;

    // Generate a unique file name
    final fileName = const Uuid().v4();

    try {
      // Create reference for track
      final String trackRefSupabase = await Supabase.instance.client.storage
          .from(SupabaseConstants.users)
          .upload("/$userId/${SupabaseConstants.tracks}/$fileName.mp3", file);

      String trackUrl = SupabaseConstants.downloadUrl + trackRefSupabase;

      final duration = await getAudioDuration(file);

      final trackRefFirebase = FirebaseFirestore.instance
          .collection(FirebaseCollectionName.tracks)
          .doc();

      Track track = Track(
        trackId: trackRefFirebase.id,
        userId: userId,
        albumId: albumId,
        ownerName: ownerName,
        fileUrl: trackUrl,
        fileType: FileType.audio,
        fileName: fileName,
        createdAt: null,
        coverId: coverId,
        trackName: trackName,
        trackDescription: trackDescription,
        trackSettings: trackSettings,
        streams: 0,
        duration: duration.inSeconds,
        fileStorageId: trackRefSupabase,
      );

      await trackRefFirebase.set(track.toJson());

      return true;
    } catch (e) {
      debugPrint("error: ${e.toString()}");
      return false;
    } finally {
      isLoading = false;
    }
  }

  Future<Duration> getAudioDuration(File file) async {
    final player = AudioPlayer();

    try {
      await player.setFilePath(file.path);
      return player.duration ?? Duration.zero;
    } finally {
      await player.dispose();
    }
  }
}
