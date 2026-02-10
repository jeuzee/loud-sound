import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/state/likes/models/like.dart';
import 'package:loud_sound/state/likes/models/like_dislike_request.dart';
import 'package:loud_sound/state/playlists/models/playlist.dart';
import 'package:loud_sound/typedef/is_loading.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'like_dislike_playlist_provider.g.dart';

@riverpod
class LikeDislikePlaylist extends _$LikeDislikePlaylist {
  @override
  IsLoading build() => false;

  set isLoading(IsLoading value) => state = value;

  Future<bool> toggleLike({required LikeDislikeRequest<Playlist> request}) async {
    isLoading = true;
    try {
      final query = FirebaseFirestore.instance
          .collection(FirebaseCollectionName.likes)
          .where(FirebaseFieldName.playlistId, isEqualTo: request.item.playlistId)
          .where(FirebaseFieldName.userId, isEqualTo: request.likedBy)
          .get();

      // Check if the user has already liked the playlist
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
      LikeDislikeRequest<Playlist> request,
      ) async {
    try {
      await query.then((snapshot) async {
        for (final doc in snapshot.docs) {
          await doc.reference.delete();
        }
      });
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<bool> _addLike(LikeDislikeRequest<Playlist> request) async {
    final like = Like(
      playlistId: request.item.playlistId,
      likedBy: request.likedBy,
      date: DateTime.now(),
    );

    try {
      await FirebaseFirestore.instance
          .collection(FirebaseCollectionName.likes)
          .add(like.toJson());

      return true;
    } catch (e) {
      debugPrint("error: $e");
      return false;
    }
  }
}
