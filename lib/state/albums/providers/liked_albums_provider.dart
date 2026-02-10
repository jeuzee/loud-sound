import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:loud_sound/state/albums/models/album.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/typedef/user_id.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'liked_albums_provider.g.dart';

@riverpod
Stream<List<Album>> likedAlbums(Ref ref, UserId userId) async* {
  final likesStream = FirebaseFirestore.instance
      .collection(FirebaseCollectionName.likes)
      .where(FirebaseFieldName.userId, isEqualTo: userId)
      .where(FirebaseFieldName.albumId, isNull: false)
      .orderBy(FirebaseFieldName.date, descending: true)
      .snapshots();

  await for (final likesSnapshot in likesStream) {
    if (likesSnapshot.docs.isEmpty) {
      yield [];
      continue;
    }

    final albumIds = likesSnapshot.docs
        .map((doc) => doc[FirebaseFieldName.albumId] as String)
        .toList();

    final List<Album> albums = [];

    for (final albumId in albumIds) {
      final snap = await FirebaseFirestore.instance
          .collection(FirebaseCollectionName.albums)
          .doc(albumId)
          .get();

      if (snap.exists) {
        albums.add(Album.fromJson(snap.data()!));
      }
    }

    yield albums;
  }
}
