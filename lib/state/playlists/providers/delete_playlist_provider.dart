import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/state/playlists/models/playlist.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/playlists/providers/remove_track_from_playlist_provider.dart';
import 'package:loud_sound/state/tracks/models/track.dart';
import 'package:loud_sound/typedef/is_loading.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'delete_playlist_provider.g.dart';

@riverpod
class DeletePlaylist extends _$DeletePlaylist {
  @override
  IsLoading build() => false;

  Future<bool> deletePlaylist({required Playlist playlist}) async {
    state = true;

    try {
      // If playlists will have custom covers
      // await _deletePlaylistFiles(playlist: playlist);

      // final cover = await ref.read(coverByIdProvider(playlist.coverId).future);
      // if (!cover.isDefault) {
      //   await _deleteAllDocuments(
      //     inCollection: FirebaseCollectionName.covers,
      //     whereFieldName: FirebaseFieldName.coverId,
      //     itemId: playlist.coverId,
      //   );
      // }
      await _deleteAllDocuments(
        inCollection: FirebaseCollectionName.likes,
        whereFieldName: FirebaseFieldName.playlistId,
        itemId: playlist.playlistId,
      );

      await _deleteAllTracksFromPlaylist(playlist: playlist);

      final playlistInCollection = await FirebaseFirestore.instance
          .collection(FirebaseCollectionName.playlists)
          .doc(playlist.playlistId)
          .get();

      if (playlistInCollection.exists) {
        await playlistInCollection.reference.delete();
      }

      return true;
    } catch (_) {
      return false;
    } finally {
      state = false;
    }
  }

  // If playlists will have custom covers, then these methods needed

  // Future<void> _deletePlaylistFiles({required Playlist playlist}) async {
  //   final cover = await ref.read(coverByIdProvider(playlist.coverId).future);
  //   final imageFileName = cover.fileName;
  //   final userId = playlist.userId;
  //
  //   List<String> paths;
  //
  //   if (!cover.isDefault) {
  //     paths = [
  //       '$userId/${SupabaseConstants.images}/$imageFileName.jpg',
  //       '$userId/${SupabaseConstants.thumbnails}/$imageFileName.jpg',
  //     ];
  //     await Supabase.instance.client.storage
  //         .from(SupabaseConstants.users)
  //         .remove(paths);
  //   }
  // }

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

  Future<void> _deleteAllTracksFromPlaylist({
    required Playlist playlist,
  }) async {
    final playlistRef = FirebaseFirestore.instance
        .collection(FirebaseCollectionName.playlists)
        .doc(playlist.playlistId);

    final playlistTracks = await playlistRef
        .collection(FirebaseCollectionName.playlistTracks)
        .get();

    for (final playlistTrackDoc in playlistTracks.docs) {
      final playlistTrack = Track.fromJson(playlistTrackDoc.data());

      await ref
          .read(removeTrackFromPlaylistProvider.notifier)
          .removeTrack(track: playlistTrack, playlistId: playlist.playlistId);
    }
  }
}
