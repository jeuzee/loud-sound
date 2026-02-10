import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/state/tracks/models/track.dart';
import 'package:loud_sound/typedef/user_id.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_tracks_provider.g.dart';

@riverpod
Stream<Iterable<Track>> userTracks(
    Ref ref,
    UserId userId, {
      bool withLikes = true,
    }) {
  final controller = StreamController<Iterable<Track>>();

  final sub = FirebaseFirestore.instance
      .collection(FirebaseCollectionName.tracks)
      .where(FirebaseFieldName.userId, isEqualTo: userId)
      .orderBy(FirebaseFieldName.createdAt, descending: true)
      .snapshots()
      .listen((snapshots) {
    final Iterable<Track> tracks;

    tracks = snapshots.docs.map((doc) => Track.fromJson(doc.data()));

    controller.sink.add(tracks);
  });

  ref.onDispose(() {
    sub.cancel();
    controller.close();
  });
  return controller.stream;
}
