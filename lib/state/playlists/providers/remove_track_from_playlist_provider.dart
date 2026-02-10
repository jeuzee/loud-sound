import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/playlists/models/playlist_key.dart';
import 'package:loud_sound/state/tracks/models/track.dart';
import 'package:loud_sound/typedef/is_loading.dart';
import 'package:loud_sound/typedef/playlist_id.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'remove_track_from_playlist_provider.g.dart';

@riverpod
class RemoveTrackFromPlaylist extends _$RemoveTrackFromPlaylist {
  @override
  IsLoading build() => false;

  set isLoading(IsLoading value) => state = value;

  Future<bool> removeTrack({
    required Track track,
    required PlaylistId playlistId,
  }) async {
    isLoading = true;

    final firestore = FirebaseFirestore.instance;

    try {
      await firestore.runTransaction(
        maxAttempts: 3,
        timeout: const Duration(seconds: 20),
        (transaction) async {
          final playlistRef = firestore
              .collection(FirebaseCollectionName.playlists)
              .doc(playlistId);

          final playlistSnap = await transaction.get(playlistRef);
          if (!playlistSnap.exists) return;

          final playlistTrackRef = playlistRef
              .collection(FirebaseCollectionName.playlistTracks)
              .doc(track.trackId);

          final playlistTrackSnap = await transaction.get(playlistTrackRef);
          if (!playlistTrackSnap.exists) return;

          transaction.delete(playlistTrackRef);
          transaction.update(playlistRef, {
            PlaylistKey.duration: FieldValue.increment(-track.duration),
          });
        },
      );

      return true;
    } catch (e) {
      debugPrint("error: ${e.toString()}");
      return false;
    } finally {
      isLoading = false;
    }
  }
}
