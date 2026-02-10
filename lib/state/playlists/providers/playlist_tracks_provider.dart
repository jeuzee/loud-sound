import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/state/tracks/models/track.dart';
import 'package:loud_sound/typedef/playlist_id.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'playlist_tracks_provider.g.dart';

@riverpod
Stream<Iterable<Track>> playlistTracks(Ref ref, PlaylistId playlistId) {
  final controller = StreamController<Iterable<Track>>();

  final sub = FirebaseFirestore.instance
      .collection(FirebaseCollectionName.playlists)
      .doc(playlistId)
      .collection(FirebaseCollectionName.playlistTracks)
      .orderBy(FirebaseFieldName.createdAt, descending: false)
      .snapshots()
      .listen((snapshots) {
    final tracks = snapshots.docs.map((doc) => Track.fromJson(doc.data()));
    controller.sink.add(tracks);
  });

  ref.onDispose(() {
    sub.cancel();
    controller.close();
  });
  return controller.stream;
}
