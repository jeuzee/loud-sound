import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'likes_count_provider.g.dart';

@riverpod
Stream<int> likesCount(Ref ref, String whereFieldName, String itemId) {
  return FirebaseFirestore.instance
      .collection(FirebaseCollectionName.likes)
      .where(whereFieldName, isEqualTo: itemId)
      .snapshots()
      .map((snapshot) => snapshot.docs.length);
}
