import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/state/track_upload/models/playlist_type.dart';
import 'package:loud_sound/state/tracks/models/track.dart';
import 'package:loud_sound/typedef/user_id.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'likes_playlist_tracks_provider.g.dart';

@riverpod
Stream<Iterable<Track>> likesPlaylistTracks(Ref ref, UserId userId) {
  final controller = StreamController<Iterable<Track>>();

  StreamSubscription? tracksSub;

  final playlistSub = FirebaseFirestore.instance
      .collection(FirebaseCollectionName.playlists)
      .where(FirebaseFieldName.playlistType, isEqualTo: PlaylistType.likes.name)
      .where(FirebaseFieldName.userId, isEqualTo: userId)
      .limit(1).snapshots().listen((snapshot) {
    if (snapshot.docs.isEmpty) {
      controller.add(const []);
      return;
    }
    final playlistId = snapshot.docs.first.id;

    tracksSub?.cancel();

    tracksSub = FirebaseFirestore.instance.collection(
        FirebaseCollectionName.playlists).doc(playlistId)
        .collection(FirebaseCollectionName.playlistTracks)
        .orderBy(FirebaseFieldName.createdAt, descending: false)
        .snapshots()
        .listen((snapshots) {
      final tracks = snapshots.docs.map((doc) => Track.fromJson(doc.data()));
      controller.sink.add(tracks);
    });
  });

  ref.onDispose(() {
    playlistSub.cancel();
    tracksSub?.cancel();
    controller.close();
  });
  return controller.stream;
}
