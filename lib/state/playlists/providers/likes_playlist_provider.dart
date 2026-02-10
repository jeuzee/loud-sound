import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/state/playlists/models/playlist.dart';
import 'package:loud_sound/state/track_upload/models/playlist_type.dart';
import 'package:loud_sound/typedef/user_id.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'likes_playlist_provider.g.dart';

@riverpod
Stream<Playlist> likesPlaylist(Ref ref, UserId userId) {
  return FirebaseFirestore.instance
      .collection(FirebaseCollectionName.playlists)
      .where(FirebaseFieldName.playlistType, isEqualTo: PlaylistType.likes.name)
      .where(FirebaseFieldName.userId, isEqualTo: userId)
      .limit(1)
      .snapshots()
      .map((snapshot) {
        final doc = snapshot.docs.first;
        return Playlist.fromJson(doc.data());
      });
}
