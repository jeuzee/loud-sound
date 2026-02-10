import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/state/playlists/models/playlist.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'public_playlists_provider.g.dart';

@riverpod
Stream<Iterable<Playlist>> publicPlaylists(Ref ref) {
  final controller = StreamController<Iterable<Playlist>>();

  final sub = FirebaseFirestore.instance
      .collection(FirebaseCollectionName.playlists)
      .orderBy(FirebaseFieldName.createdAt, descending: true)
      .snapshots()
      .listen((snapshots) {
    final playlists = snapshots.docs.map(
          (doc) => Playlist.fromJson(doc.data()))
        .where((playlist) => !playlist.isPrivate);
    controller.sink.add(playlists);
  });

  ref.onDispose(() {
    sub.cancel();
    controller.close();
  });
  return controller.stream;
}