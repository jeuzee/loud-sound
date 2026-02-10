import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:loud_sound/state/track_playing/models/repeat_button_state.dart';
import 'package:loud_sound/state/tracks/models/track.dart';
import 'package:loud_sound/typedef/album_id.dart';
import 'package:loud_sound/typedef/playlist_id.dart';
import 'package:loud_sound/typedef/track_id.dart';
import 'play_button_state.dart';
import 'progress_bar_state.dart';

part 'track_playing_state.freezed.dart';

@freezed
abstract class TrackPlayingState with _$TrackPlayingState {
  const factory TrackPlayingState({
    required PlayButtonState playButtonState,
    required RepeatButtonState repeatButtonState,
    required ProgressBarState progress,
    required List<Track> playlist,
    TrackId? currentTrack,
    AlbumId? albumId,
    PlaylistId? playlistId,
    required bool isShuffleEnabled,
    required bool isFirst,
    required bool isLast,
  }) = _TrackPlayingState;

  factory TrackPlayingState.initial() => TrackPlayingState(
    playButtonState: PlayButtonState.paused,
    repeatButtonState: RepeatButtonState.off,
    progress: ProgressBarState.initial(),
    playlist: [],
    currentTrack: null,
    albumId: null,
    playlistId: null,
    isShuffleEnabled: false,
    isFirst: true,
    isLast: true,
  );
}
