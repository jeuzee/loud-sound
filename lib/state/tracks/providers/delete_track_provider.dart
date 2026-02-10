import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:loud_sound/state/albums/models/album_key.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/state/constants/supabase_constants.dart';
import 'package:loud_sound/state/covers/providers/cover_by_id_provider.dart';
import 'package:loud_sound/state/playlists/providers/remove_track_from_playlist_provider.dart';
import 'package:loud_sound/state/tracks/models/track.dart';
import 'package:loud_sound/typedef/is_loading.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'delete_track_provider.g.dart';

@riverpod
class DeleteTrack extends _$DeleteTrack {
  @override
  IsLoading build() => false;

  Future<bool> deleteTrack({required Track track}) async {
    state = true;

    try {
      await _deleteTrackFiles(track: track);

      await _deleteAllDocuments(
        inCollection: FirebaseCollectionName.comments,
        whereFieldName: FirebaseFieldName.trackId,
        itemId: track.trackId,
      );

      await _deleteAllDocuments(
        inCollection: FirebaseCollectionName.likes,
        whereFieldName: FirebaseFieldName.trackId,
        itemId: track.trackId,
      );

      final cover = await ref.read(coverByIdProvider(track.coverId).future);
      if (!cover.isDefault && track.albumId == null) {
        await _deleteAllDocuments(
          inCollection: FirebaseCollectionName.covers,
          whereFieldName: FirebaseFieldName.coverId,
          itemId: track.coverId,
        );
      }

      await _deleteAllDocumentsFromPlaylists(track: track);

      await _updateAlbumDuration(track: track);

      final trackInCollection = await FirebaseFirestore.instance
          .collection(FirebaseCollectionName.tracks)
          .doc(track.trackId)
          .get();

      if (trackInCollection.exists) {
        await trackInCollection.reference.delete();
      }

      return true;
    } catch (_) {
      return false;
    } finally {
      state = false;
    }
  }

  Future<void> _deleteTrackFiles({required Track track}) async {
    final trackFileName = track.fileName;

    final cover = await ref.read(coverByIdProvider(track.coverId).future);

    final imageFileName = cover.fileName;

    final userId = track.userId;

    List<String> paths;

    if (cover.isDefault || track.albumId != null) {
      paths = ['$userId/${SupabaseConstants.tracks}/$trackFileName.mp3'];
    } else {
      paths = [
        '$userId/${SupabaseConstants.tracks}/$trackFileName.mp3',
        '$userId/${SupabaseConstants.images}/$imageFileName.jpg',
        '$userId/${SupabaseConstants.thumbnails}/$imageFileName.jpg',
      ];
    }

    await Supabase.instance.client.storage
        .from(SupabaseConstants.users)
        .remove(paths);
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

  Future<void> _deleteAllDocumentsFromPlaylists({required Track track}) async {
    final playlists = await FirebaseFirestore.instance
        .collection(FirebaseCollectionName.playlists)
        .get();

    for (final playlistDoc in playlists.docs) {
      final playlistTrackRef = playlistDoc.reference
          .collection(FirebaseCollectionName.playlistTracks)
          .doc(track.trackId);

      final playlistTrackSnap = await playlistTrackRef.get();
      if (playlistTrackSnap.exists) {
        final playlistId = playlistDoc.id;
        await ref
            .read(removeTrackFromPlaylistProvider.notifier)
            .removeTrack(track: track, playlistId: playlistId);
      }
    }
  }

  Future<void> _updateAlbumDuration({required Track track}) async {
    if (track.albumId == null) return;
    final albumRef = FirebaseFirestore.instance
        .collection(FirebaseCollectionName.albums)
        .doc(track.albumId);

    await albumRef.update({
      AlbumKey.duration: FieldValue.increment(-track.duration),
    });
  }
}
