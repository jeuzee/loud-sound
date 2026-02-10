import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:loud_sound/state/comments/models/comment_key.dart';
import 'package:loud_sound/typedef/comment_id.dart';

import 'package:loud_sound/state/converters/server_timestamp_converter.dart';
import 'package:loud_sound/typedef/track_id.dart';
import 'package:loud_sound/typedef/user_id.dart';


part 'comment.freezed.dart';

part 'comment.g.dart';

@freezed
abstract class Comment with _$Comment {
  const factory Comment({
    @JsonKey(name: CommentKey.commentId) required CommentId commentId,
    required String comment,
    @JsonKey(name: CommentKey.createdAt)
    @ServerTimestampConverter()
    DateTime? createdAt,
    @JsonKey(name: CommentKey.userId) required UserId fromUserId,
    @JsonKey(name: CommentKey.trackId) required TrackId onTrackId,
  }) = _Comment;

  /// Standard JSON serialization/deserialization
  factory Comment.fromJson(Map<String, dynamic> json) =>
      _$CommentFromJson(json);
}
