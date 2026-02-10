import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:loud_sound/state/constants/date_sorting.dart';
import 'package:loud_sound/typedef/album_id.dart';

part 'album_tracks_request.freezed.dart';

@freezed
abstract class AlbumTracksRequest with _$AlbumTracksRequest {
  const factory AlbumTracksRequest({
    required AlbumId albumId,
    @Default(true) bool sortByCreatedAt,
    @Default(DateSorting.newestOnTop) DateSorting dateSorting,
  }) = _AlbumTracksRequest;
}
