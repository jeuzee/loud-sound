import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/typedef/playlist_id.dart';
import 'package:loud_sound/typedef/track_id.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'is_track_in_playlist_provider.g.dart';

@riverpod
Stream<bool> isTrackInPlaylist(
  Ref ref,
  PlaylistId playlistId,
  TrackId trackId,
) {
  return FirebaseFirestore.instance
      .collection(FirebaseCollectionName.playlists)
      .doc(playlistId)
      .collection(FirebaseCollectionName.playlistTracks)
      .where(FirebaseFieldName.trackId, isEqualTo: trackId)
      .snapshots()
      .map((snapshot) => snapshot.docs.isNotEmpty);
}
