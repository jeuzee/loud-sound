import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/typedef/track_id.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'track_comments_count_provider.g.dart';

@riverpod
Stream<int> trackCommentsCount(Ref ref, TrackId trackId) {
  return FirebaseFirestore.instance
      .collection(FirebaseCollectionName.comments)
      .where(FirebaseFieldName.trackId, isEqualTo: trackId)
      .snapshots()
      .map((snapshot) => snapshot.docs.length);
}