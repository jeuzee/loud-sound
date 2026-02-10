import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:loud_sound/state/constants/date_sorting.dart';
import 'package:loud_sound/typedef/track_id.dart';

part 'track_comments_request.freezed.dart';

@freezed
abstract class TrackCommentsRequest with _$TrackCommentsRequest {
  const factory TrackCommentsRequest({
    required TrackId trackId,
    @Default(true) bool sortByCreatedAt,
    @Default(DateSorting.newestOnTop) DateSorting dateSorting,
    int? limit,
  }) = _TrackCommentsRequest;
}
