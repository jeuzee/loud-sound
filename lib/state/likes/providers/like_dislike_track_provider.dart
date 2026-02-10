import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/state/likes/models/like.dart';
import 'package:loud_sound/state/likes/models/like_dislike_request.dart';
import 'package:loud_sound/state/playlists/providers/add_track_to_playlist_provider.dart';
import 'package:loud_sound/state/playlists/providers/remove_track_from_playlist_provider.dart';
import 'package:loud_sound/state/track_upload/models/playlist_type.dart';
import 'package:loud_sound/state/tracks/models/track.dart';
import 'package:loud_sound/typedef/is_loading.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'like_dislike_track_provider.g.dart';

@riverpod
class LikeDislikeTrack extends _$LikeDislikeTrack {
  @override
  IsLoading build() => false;

  set isLoading(IsLoading value) => state = value;

  Future<bool> toggleLike({required LikeDislikeRequest<Track> request}) async {
    isLoading = true;
    try {
      final query = FirebaseFirestore.instance
          .collection(FirebaseCollectionName.likes)
          .where(FirebaseFieldName.trackId, isEqualTo: request.item.trackId)
          .where(FirebaseFieldName.userId, isEqualTo: request.likedBy)
          .get();

      // Check if the user has already liked the track
      final hasLiked = await query.then((snapshot) => snapshot.docs.isNotEmpty);

      if (hasLiked) {
        // Delete the like
        return await _removeLike(query, request);
      } else {
        // Add a new like
        return await _addLike(request);
      }
    } catch (_) {
      return false;
    } finally {
      isLoading = false;
    }
  }

  Future<bool> _removeLike(
    Future<QuerySnapshot> query,
    LikeDislikeRequest<Track> request,
  ) async {
    try {
      await query.then((snapshot) async {
        for (final doc in snapshot.docs) {
          await doc.reference.delete();
        }
      });

      final likesPlaylist = await FirebaseFirestore.instance
          .collection(FirebaseCollectionName.playlists)
          .where(
            FirebaseFieldName.playlistType,
            isEqualTo: PlaylistType.likes.name,
          )
          .where(FirebaseFieldName.userId, isEqualTo: request.likedBy)
          .limit(1)
          .get();

      if (likesPlaylist.docs.isEmpty) {
        throw Exception("Likes playlist not found");
      }

      await ref
          .read(removeTrackFromPlaylistProvider.notifier)
          .removeTrack(
            track: request.item,
            playlistId: likesPlaylist.docs.first.id,
          );

      return true;
    } catch (_) {
      return false;
    }
  }

  Future<bool> _addLike(LikeDislikeRequest<Track> request) async {
    final like = Like(
      trackId: request.item.trackId,
      likedBy: request.likedBy,
      date: DateTime.now(),
    );

    try {
      await FirebaseFirestore.instance
          .collection(FirebaseCollectionName.likes)
          .add(like.toJson());

      final likesPlaylist = await FirebaseFirestore.instance
          .collection(FirebaseCollectionName.playlists)
          .where(
            FirebaseFieldName.playlistType,
            isEqualTo: PlaylistType.likes.name,
          )
          .where(FirebaseFieldName.userId, isEqualTo: request.likedBy)
          .limit(1)
          .get();

      if (likesPlaylist.docs.isEmpty) {
        throw Exception("Likes playlist not found");
      }

      await ref
          .read(addTrackToPlaylistProvider.notifier)
          .addTrack(
            track: request.item,
            playlistId: likesPlaylist.docs.first.id,
          );

      return true;
    } catch (e) {
      debugPrint("error: $e");
      return false;
    }
  }
}
