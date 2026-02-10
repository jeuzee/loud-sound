import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/covers/models/cover.dart';
import 'package:loud_sound/typedef/cover_id.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'cover_by_id_provider.g.dart';

@riverpod
Stream<Cover> coverById(Ref ref, CoverId coverId) {
  return FirebaseFirestore.instance
      .collection(FirebaseCollectionName.covers)
      .where(FieldPath.documentId, isEqualTo: coverId)
      .limit(1)
      .snapshots()
      .map((snapshot) {
        final doc = snapshot.docs.first;
        return Cover.fromJson(doc.data());
      });
}
