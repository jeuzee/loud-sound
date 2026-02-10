import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/state/albums/models/album.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'all_albums_provider.g.dart';

@riverpod
Stream<Iterable<Album>> allAlbums(Ref ref) {
  final controller = StreamController<Iterable<Album>>();

  final sub = FirebaseFirestore.instance
      .collection(FirebaseCollectionName.albums)
      .orderBy(FirebaseFieldName.createdAt, descending: true)
      .snapshots()
      .listen((snapshots) {
    final albums = snapshots.docs.map(
          (doc) => Album.fromJson(doc.data()),
    );
    controller.sink.add(albums);
  });

  ref.onDispose(() {
    sub.cancel();
    controller.close();
  });
  return controller.stream;
}
