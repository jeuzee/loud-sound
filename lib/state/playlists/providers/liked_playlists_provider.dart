import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:loud_sound/state/playlists/models/playlist.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/typedef/user_id.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'liked_playlists_provider.g.dart';

@riverpod
Stream<List<Playlist>> likedPlaylists(Ref ref, UserId userId) async* {
  final likesStream = FirebaseFirestore.instance
      .collection(FirebaseCollectionName.likes)
      .where(FirebaseFieldName.userId, isEqualTo: userId)
      .where(FirebaseFieldName.playlistId, isNull: false)
      .orderBy(FirebaseFieldName.date, descending: true)
      .snapshots();

  await for (final likesSnapshot in likesStream) {
    if (likesSnapshot.docs.isEmpty) {
      yield [];
      continue;
    }

    final playlistIds = likesSnapshot.docs
        .map((doc) => doc[FirebaseFieldName.playlistId] as String)
        .toList();

    final List<Playlist> playlists = [];

    for (final playlistId in playlistIds) {
      final snap = await FirebaseFirestore.instance
          .collection(FirebaseCollectionName.playlists)
          .doc(playlistId)
          .get();

      if (snap.exists) {
        playlists.add(Playlist.fromJson(snap.data()!));
      }
    }

    yield playlists;
  }
}
