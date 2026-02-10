import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:loud_sound/state/comments/models/comment.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/typedef/is_loading.dart';
import 'package:loud_sound/typedef/track_id.dart';
import 'package:loud_sound/typedef/user_id.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'send_comment_provider.g.dart';

@riverpod
class SendComment extends _$SendComment {
  @override
  IsLoading build() => false;

  Future<bool> sendComment({
    required UserId userId,
    required TrackId trackId,
    required String comment,
  }) async {
    if (!ref.mounted) return false;
    state = true;

    try {
      final commentRef = FirebaseFirestore.instance
          .collection(FirebaseCollectionName.comments)
          .doc();

      final commentPayload = Comment(
        commentId: commentRef.id,
        comment: comment,
        fromUserId: userId,
        onTrackId: trackId,
      );
      await commentRef.set(commentPayload.toJson());

      return true;
    } catch (_) {
      return false;
    } finally {
      if (ref.mounted) {
        state = false;
      }
    }
  }
}
