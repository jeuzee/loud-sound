import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:loud_sound/state/playlists/models/playlist.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/track_upload/models/playlist_type.dart';
import 'package:loud_sound/typedef/playlist_id.dart';
import 'package:loud_sound/typedef/cover_id.dart';
import 'package:loud_sound/typedef/is_loading.dart';
import 'package:loud_sound/typedef/user_id.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'playlist_upload_provider.g.dart';

@riverpod
class PlaylistUpload extends _$PlaylistUpload {
  @override
  IsLoading build() => false;

  set isLoading(IsLoading value) => state = value;

  Future<PlaylistId?> upload({
    required String playlistName,
    required CoverId coverId,
    required UserId userId,
    required int duration,
    required String ownerName,
    required bool isPrivate,
  }) async {
    isLoading = true;

    try {
      final playlistRef = FirebaseFirestore.instance
          .collection(FirebaseCollectionName.playlists)
          .doc();

      Playlist playlist = Playlist(
        playlistId: playlistRef.id,
        userId: userId,
        coverId: coverId,
        playlistName: playlistName,
        createdAt: null,
        duration: duration,
        playlistType: PlaylistType.playlist,
        isPrivate: isPrivate,
        ownerName: ownerName,
      );

      await playlistRef.set(playlist.toJson());

      return playlistRef.id;
    } catch (e) {
      debugPrint("error: ${e.toString()}");
      return null;
    } finally {
      isLoading = false;
    }
  }
}
