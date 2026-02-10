import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/typedef/user_id.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:loud_sound/state/constants/firebase_field_name.dart';

part 'owner_name_provider.g.dart';

@riverpod
Stream<String> ownerName(Ref ref, UserId userId) {
  return FirebaseFirestore.instance
      .collection(FirebaseCollectionName.users)
      .where(FirebaseFieldName.userId, isEqualTo: userId)
      .limit(1)
      .snapshots()
      .map((snapshot) {
    final data = snapshot.docs.first.data();
    return data[FirebaseFieldName.displayName];
  });
}
