// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Comment _$CommentFromJson(Map<String, dynamic> json) => _Comment(
  commentId: json['comment_id'] as String,
  comment: json['comment'] as String,
  createdAt: const ServerTimestampConverter().fromJson(json['created_at']),
  fromUserId: json['uid'] as String,
  onTrackId: json['track_id'] as String,
);

Map<String, dynamic> _$CommentToJson(_Comment instance) => <String, dynamic>{
  'comment_id': instance.commentId,
  'comment': instance.comment,
  'created_at': const ServerTimestampConverter().toJson(instance.createdAt),
  'uid': instance.fromUserId,
  'track_id': instance.onTrackId,
};
