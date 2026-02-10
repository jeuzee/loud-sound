import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:loud_sound/state/auth/providers/user_id_provider.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'has_liked_provider.g.dart';

@riverpod
Stream<bool> hasLiked(Ref ref, String whereFieldName, String itemId) {
  final userId = ref.watch(userIdProvider);

  if (userId == null) {
    return Stream.value(false);
  }

  return FirebaseFirestore.instance
      .collection(FirebaseCollectionName.likes)
      .where(whereFieldName, isEqualTo: itemId)
      .where(FirebaseFieldName.userId, isEqualTo: userId)
      .snapshots()
      .map((snapshot) => snapshot.docs.isNotEmpty);
}
