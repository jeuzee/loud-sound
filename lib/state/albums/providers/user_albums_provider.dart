import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/state/albums/models/album.dart';
import 'package:loud_sound/typedef/user_id.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_albums_provider.g.dart';

@riverpod
Stream<Iterable<Album>> userAlbums(
  Ref ref,
  UserId userId, {
  bool withLikes = true,
}) {
  final controller = StreamController<Iterable<Album>>();

  final sub = FirebaseFirestore.instance
      .collection(FirebaseCollectionName.albums)
      .where(FirebaseFieldName.userId, isEqualTo: userId)
      .orderBy(FirebaseFieldName.createdAt, descending: true)
      .snapshots()
      .listen((snapshots) {
        final Iterable<Album> albums;

        albums = snapshots.docs.map((doc) => Album.fromJson(doc.data()));

        controller.sink.add(albums);
      });

  ref.onDispose(() {
    sub.cancel();
    controller.close();
  });
  return controller.stream;
}
