import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/state/albums/models/album.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:string_utilities/string_utilities.dart';

part 'albums_by_search_term_provider.g.dart';

@riverpod
Stream<Iterable<Album>> albumsBySearchTerm(Ref ref, String searchTerm) {
  final controller = StreamController<Iterable<Album>>();

  final sub = FirebaseFirestore.instance
      .collection(FirebaseCollectionName.albums)
      .orderBy(FirebaseFieldName.createdAt, descending: true)
      .snapshots()
      .listen((snapshot) {
    final albums = snapshot.docs
        .map((doc) => Album.fromJson(doc.data()))
        .where(
          (album) =>
      (album.albumName.toLowerCase().contains(
        searchTerm.toLowerCase(),
      ) ||
          album.ownerName.toLowerCase().contains(
            searchTerm.toLowerCase(),
          )) &&
          !searchTerm.isBlank(),
    );
    controller.add(albums);
  });

  ref.onDispose(() {
    sub.cancel();
    controller.close();
  });

  return controller.stream;
}
