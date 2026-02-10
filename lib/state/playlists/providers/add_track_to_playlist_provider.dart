import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/tracks/models/track.dart';
import 'package:loud_sound/state/tracks/models/track_key.dart';
import 'package:loud_sound/typedef/is_loading.dart';
import 'package:loud_sound/typedef/playlist_id.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'add_track_to_playlist_provider.g.dart';

@riverpod
class AddTrackToPlaylist extends _$AddTrackToPlaylist {
  @override
  IsLoading build() => false;

  set isLoading(IsLoading value) => state = value;

  Future<bool> addTrack({
    required Track track,
    required PlaylistId playlistId,
  }) async {
    isLoading = true;

    final firestore = FirebaseFirestore.instance;

    try {
      await firestore.runTransaction((transaction) async {
        final playlistRef = firestore
            .collection(FirebaseCollectionName.playlists)
            .doc(playlistId);

        final playlistSnap = await transaction.get(playlistRef);

        if (!playlistSnap.exists) return;

        final playlistTrackRef = playlistRef
            .collection(FirebaseCollectionName.playlistTracks)
            .doc(track.trackId);

        final playlistTrackSnap = await transaction.get(playlistTrackRef);
        if (playlistTrackSnap.exists) return;

        transaction.set(playlistTrackRef, {
          ...track.toJson(),
          TrackKey.playlistId: playlistId,
        });

        transaction.update(playlistRef, {
          TrackKey.duration: FieldValue.increment(track.duration),
        });
      });

      return true;
    } catch (e) {
      debugPrint("error: ${e.toString()}");
      return false;
    } finally {
      isLoading = false;
    }
  }
}
