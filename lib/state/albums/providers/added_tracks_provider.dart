import 'package:loud_sound/state/tracks/models/track_to_add.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'added_tracks_provider.g.dart';

@riverpod
class AddedTracks extends _$AddedTracks {
  @override
  List<TrackToAdd> build() => [];

  void add(TrackToAdd track) {
    state = [...state, track];
  }

  void remove(TrackToAdd track) {
    state = state.where((t) => t.file.path != track.file.path).toList();
  }

  void clear() {
    state = [];
  }
}