import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:loud_sound/state/albums/models/album.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/state/constants/supabase_constants.dart';
import 'package:loud_sound/state/covers/providers/cover_by_id_provider.dart';
import 'package:loud_sound/state/tracks/models/track.dart';
import 'package:loud_sound/state/tracks/providers/delete_track_provider.dart';
import 'package:loud_sound/typedef/is_loading.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'delete_album_provider.g.dart';

@riverpod
class DeleteAlbum extends _$DeleteAlbum {
  @override
  IsLoading build() => false;

  Future<bool> deleteAlbum({required Album album}) async {
    state = true;

    try {
      await _deleteAlbumFiles(album: album);

      await _deleteAllDocuments(
        inCollection: FirebaseCollectionName.likes,
        whereFieldName: FirebaseFieldName.albumId,
        itemId: album.albumId,
      );

      final cover = await ref.read(coverByIdProvider(album.coverId).future);
      if (!cover.isDefault) {
        await _deleteAllDocuments(
          inCollection: FirebaseCollectionName.covers,
          whereFieldName: FirebaseFieldName.coverId,
          itemId: album.coverId,
        );
      }

      await _deleteAllTracksFromAlbum(album: album);

      final albumInCollection = await FirebaseFirestore.instance
          .collection(FirebaseCollectionName.albums)
          .doc(album.albumId)
          .get();

      if (albumInCollection.exists) {
        await albumInCollection.reference.delete();
      }

      return true;
    } catch (_) {
      return false;
    } finally {
      state = false;
    }
  }

  Future<void> _deleteAlbumFiles({required Album album}) async {
    final cover = await ref.read(coverByIdProvider(album.coverId).future);
    final imageFileName = cover.fileName;
    final userId = album.userId;

    List<String> paths;

    if (!cover.isDefault) {
      paths = [
        '$userId/${SupabaseConstants.images}/$imageFileName.jpg',
        '$userId/${SupabaseConstants.thumbnails}/$imageFileName.jpg',
      ];
      await Supabase.instance.client.storage
          .from(SupabaseConstants.users)
          .remove(paths);
    }
  }

  Future<void> _deleteAllDocuments({
    required String inCollection,
    required String whereFieldName,
    required String itemId,
  }) async {
    return FirebaseFirestore.instance.runTransaction(
      maxAttempts: 3,
      timeout: const Duration(seconds: 20),
      (transaction) async {
        final query = await FirebaseFirestore.instance
            .collection(inCollection)
            .where(whereFieldName, isEqualTo: itemId)
            .get();

        for (final doc in query.docs) {
          transaction.delete(doc.reference);
        }
      },
    );
  }

  Future<void> _deleteAllTracksFromAlbum({required Album album}) async {
    final albumTracksSnapshot = await FirebaseFirestore.instance
        .collection(FirebaseCollectionName.tracks)
        .where(FirebaseFieldName.albumId, isEqualTo: album.albumId)
        .get();

    final albumTracks = albumTracksSnapshot.docs
        .map((doc) => Track.fromJson(doc.data()))
        .toList();

    for (final track in albumTracks) {
      await ref.read(deleteTrackProvider.notifier).deleteTrack(track: track);
    }
  }
}
