import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:loud_sound/state/albums/models/album.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/typedef/album_id.dart';
import 'package:loud_sound/typedef/cover_id.dart';
import 'package:loud_sound/typedef/is_loading.dart';
import 'package:loud_sound/typedef/user_id.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'album_upload_provider.g.dart';

@riverpod
class AlbumUpload extends _$AlbumUpload {
  @override
  IsLoading build() => false;

  set isLoading(IsLoading value) => state = value;

  Future<AlbumId?> upload({
    required String albumName,
    required CoverId coverId,
    required UserId userId,
    required String ownerName,
    required int duration,
  }) async {
    isLoading = true;

    try {

      final albumRef = FirebaseFirestore.instance
          .collection(FirebaseCollectionName.albums).doc();

      Album album = Album(
        albumId: albumRef.id,
        userId: userId,
        coverId: coverId,
        albumName: albumName,
        createdAt: null,
        duration: duration,
        ownerName: ownerName,
      );

      await albumRef.set(album.toJson());

      return albumRef.id;
    } catch (e) {
      debugPrint("error: ${e.toString()}");
      return null;
    } finally {
      isLoading = false;
    }
  }
}
