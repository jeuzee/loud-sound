import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:loud_sound/typedef/user_id.dart';

part 'like_dislike_request.freezed.dart';

@freezed
abstract class LikeDislikeRequest<T> with _$LikeDislikeRequest<T> {
  const factory LikeDislikeRequest({
    required T item,
    required UserId likedBy,
  }) = _LikeDislikeRequest<T>;

}
