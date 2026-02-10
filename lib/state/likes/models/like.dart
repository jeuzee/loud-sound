import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/typedef/album_id.dart';
import 'package:loud_sound/typedef/playlist_id.dart';
import 'package:loud_sound/typedef/track_id.dart';
import 'package:loud_sound/typedef/user_id.dart';

part 'like.freezed.dart';

part 'like.g.dart';

@freezed
abstract class Like with _$Like {
  const factory Like({
    @JsonKey(name: FirebaseFieldName.trackId) TrackId? trackId,
    @JsonKey(name: FirebaseFieldName.albumId) AlbumId? albumId,
    @JsonKey(name: FirebaseFieldName.playlistId) PlaylistId? playlistId,

    @JsonKey(name: FirebaseFieldName.userId) required UserId likedBy,
    @JsonKey(name: FirebaseFieldName.date) required DateTime date,
  }) = _Like;

  factory Like.fromJson(Map<String, dynamic> json) => _$LikeFromJson(json);

}
