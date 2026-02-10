import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/state/covers/models/cover.dart';
import 'package:loud_sound/state/covers/models/cover_type.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'default_cover_provider.g.dart';

@riverpod
Stream<Cover> defaultCover(Ref ref) {
  return FirebaseFirestore.instance
      .collection(FirebaseCollectionName.covers)
      .where(FirebaseFieldName.isDefault, isEqualTo: true)
      .where(
        FirebaseFieldName.coverType,
        isEqualTo: CoverType.defaultCover.name,
      )
      .limit(1)
      .snapshots()
      .map((snapshot) {
        final doc = snapshot.docs.first;
        return Cover.fromJson(doc.data());
      });
}
