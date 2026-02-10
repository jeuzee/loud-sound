import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:loud_sound/state/albums/models/album_tracks_request.dart';
import 'package:loud_sound/state/albums/models/album_with_tracks.dart';
import 'package:loud_sound/state/tracks/models/track.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/state/albums/models/album.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'specific_album_with_tracks_provider.g.dart';

@riverpod
Stream<AlbumWithTracks> specificAlbumWithTracks(
  Ref ref,
  AlbumTracksRequest request,
) {
  final controller = StreamController<AlbumWithTracks>();

  Album? album;
  Iterable<Track>? tracks;

  void notify() {
    if (album != null && tracks != null) {
      controller.add(AlbumWithTracks(album: album!, tracks: tracks!));
    }
  }

  final albumSub = FirebaseFirestore.instance
      .collection(FirebaseCollectionName.albums)
      .where(FieldPath.documentId, isEqualTo: request.albumId)
      .limit(1)
      .snapshots()
      .listen((snapshot) {
        if (snapshot.docs.isEmpty) {
          album = null;
          tracks = null;
          return;
        }
        final doc = snapshot.docs.first;

        album = Album.fromJson(doc.data());
        notify();
      });

  final tracksQuery = FirebaseFirestore.instance
      .collection(FirebaseCollectionName.tracks)
      .where(FirebaseFieldName.albumId, isEqualTo: request.albumId)
      .orderBy(
        FirebaseFieldName.createdAt,
        descending: request.sortByCreatedAt,
      );

  final tracksSub = tracksQuery.snapshots().listen((snapshot) {
    tracks = snapshot.docs.map((doc) {
      return Track.fromJson(doc.data());
    }).toList();
    notify();
  });

  ref.onDispose(() {
    albumSub.cancel();
    tracksSub.cancel();
    controller.close();
  });

  return controller.stream;
}
