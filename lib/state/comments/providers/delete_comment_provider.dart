import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/typedef/comment_id.dart';
import 'package:loud_sound/typedef/is_loading.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'delete_comment_provider.g.dart';

@riverpod
class DeleteComment extends _$DeleteComment {
  @override
  IsLoading build() => false;

  Future<bool> deleteComment({required CommentId commentId}) async {
    try {
      state = true;

      final query = FirebaseFirestore.instance
          .collection(FirebaseCollectionName.comments)
          .where(FieldPath.documentId, isEqualTo: commentId)
          .limit(1)
          .get();

      await query.then((query) async {
        for (final doc in query.docs) {
          await doc.reference.delete();
        }
      });

      return true;
    } catch (_) {
      return false;
    } finally {
      state = false;
    }
  }
}
