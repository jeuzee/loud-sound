import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/state/tracks/models/track.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:string_utilities/string_utilities.dart';

part 'tracks_by_search_term_provider.g.dart';

@riverpod
Stream<Iterable<Track>> tracksBySearchTerm(Ref ref, String searchTerm) {
  final controller = StreamController<Iterable<Track>>();

  final sub = FirebaseFirestore.instance
      .collection(FirebaseCollectionName.tracks)
      .orderBy(FirebaseFieldName.createdAt, descending: true)
      .snapshots()
      .listen((snapshot) {
        final tracks = snapshot.docs
            .map((doc) => Track.fromJson(doc.data()))
            .where(
              (track) =>
                  (track.trackName.toLowerCase().contains(
                        searchTerm.toLowerCase(),
                      ) ||
                      track.ownerName.toLowerCase().contains(
                        searchTerm.toLowerCase(),
                      )) &&
                  !searchTerm.isBlank(),
            );
        controller.add(tracks);
      });

  ref.onDispose(() {
    sub.cancel();
    controller.close();
  });

  return controller.stream;
}
