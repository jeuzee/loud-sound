import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'selected_playlists_provider.g.dart';

@riverpod
class SelectedPlaylists extends _$SelectedPlaylists {
  @override
  Set<String> build() => {};

  void toggle(String playlistId) {
    if (state.contains(playlistId)) {
      state = {...state}..remove(playlistId);
    } else {
      state = {...state, playlistId};
    }
  }

  void clear() => state = {};
}