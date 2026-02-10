import 'package:flutter/foundation.dart';

@immutable
class CommentKey {
  static const userId = 'uid';
  static const commentId = 'comment_id';
  static const createdAt = 'created_at';
  static const trackId = 'track_id';
  static const comment = 'comment';

  const CommentKey._();
}
