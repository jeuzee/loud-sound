import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/state/playlists/models/playlist.dart';
import 'package:loud_sound/state/track_upload/models/playlist_type.dart';
import 'package:loud_sound/typedef/user_id.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_playlists_provider.g.dart';

@riverpod
Stream<Iterable<Playlist>> userPlaylists(Ref ref, UserId userId) {
  final controller = StreamController<Iterable<Playlist>>();

  final sub = FirebaseFirestore.instance
      .collection(FirebaseCollectionName.playlists)
      .where(FirebaseFieldName.userId, isEqualTo: userId)
      .where(
        FirebaseFieldName.playlistType,
        isEqualTo: PlaylistType.playlist.name,
      )
      .orderBy(FirebaseFieldName.createdAt, descending: true)
      .snapshots()
      .listen((snapshots) {
        final Iterable<Playlist> playlists;

        playlists = snapshots.docs.map((doc) => Playlist.fromJson(doc.data()));

        controller.sink.add(playlists);
      });

  ref.onDispose(() {
    sub.cancel();
    controller.close();
  });
  return controller.stream;
}
