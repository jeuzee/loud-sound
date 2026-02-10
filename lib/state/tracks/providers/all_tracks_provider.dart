import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/state/tracks/models/track.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'all_tracks_provider.g.dart';

@riverpod
Stream<Iterable<Track>> allTracks(Ref ref) {
  final controller = StreamController<Iterable<Track>>();

  final sub = FirebaseFirestore.instance
      .collection(FirebaseCollectionName.tracks)
      .orderBy(FirebaseFieldName.createdAt, descending: true)
      .snapshots()
      .listen((snapshots) {
        final tracks = snapshots.docs.map(
          (doc) => Track.fromJson(doc.data()),
        );
        controller.sink.add(tracks);
      });

  ref.onDispose(() {
    sub.cancel();
    controller.close();
  });
  return controller.stream;
}
