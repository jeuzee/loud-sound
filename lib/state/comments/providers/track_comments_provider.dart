import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:loud_sound/state/comments/models/comment.dart';
import 'package:loud_sound/state/comments/models/track_comments_request.dart';
import 'package:loud_sound/state/constants/firebase_collection_name.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'track_comments_provider.g.dart';

@riverpod
Stream<Iterable<Comment>> trackComments(Ref ref, TrackCommentsRequest request) {
  final controller = StreamController<Iterable<Comment>>();

  final sub = FirebaseFirestore.instance
      .collection(FirebaseCollectionName.comments)
      .where(FirebaseFieldName.trackId, isEqualTo: request.trackId)
      .orderBy(FirebaseFieldName.createdAt, descending: request.sortByCreatedAt)
      .limit(request.limit ?? 100)
      .snapshots()
      .listen((snapshot) {
        final comments = snapshot.docs.map((comment) {
          return Comment.fromJson(comment.data());
        });
        controller.add(comments);
      });

  ref.onDispose(() {
    sub.cancel();
    controller.close();
  });

  return controller.stream;
}
