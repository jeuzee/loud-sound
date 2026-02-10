import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:loud_sound/state/comments/models/comment.dart';
import 'package:loud_sound/state/tracks/models/track.dart';

part 'track_with_comments.freezed.dart';

@freezed
abstract class TrackWithComments with _$TrackWithComments {
  const factory TrackWithComments({
    required Track track,
    required Iterable<Comment> comments,
  }) = _TrackWithComments;
}
