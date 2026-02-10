import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/state/playlists/models/playlist.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:string_utilities/string_utilities.dart';

part 'playlists_by_search_term_provider.g.dart';

@riverpod
Stream<Iterable<Playlist>> playlistsBySearchTerm(Ref ref, String searchTerm) {
  final controller = StreamController<Iterable<Playlist>>();

  final sub = FirebaseFirestore.instance
      .collection(FirebaseCollectionName.playlists)
      .orderBy(FirebaseFieldName.createdAt, descending: true)
      .snapshots()
      .listen((snapshot) {
    final playlists = snapshot.docs
        .map((doc) => Playlist.fromJson(doc.data()))
        .where(
          (playlist) =>
      (playlist.playlistName.toLowerCase().contains(
        searchTerm.toLowerCase(),
      ) ||
          playlist.ownerName.toLowerCase().contains(
            searchTerm.toLowerCase(),
          )) &&
          !searchTerm.isBlank(),
    );
    controller.add(playlists);
  });

  ref.onDispose(() {
    sub.cancel();
    controller.close();
  });

  return controller.stream;
}
