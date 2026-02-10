import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:loud_sound/state/track_playing/models/play_button_state.dart';

import 'package:loud_sound/state/track_playing/providers/track_playing_provider.dart';
import 'package:loud_sound/state/tracks/models/track.dart';

class PlayButton extends ConsumerWidget {
  final List<Track> tracks;

  const PlayButton({super.key, required this.tracks});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final player = ref.watch(trackPlayingProvider);
    final playerNotifier = ref.read(trackPlayingProvider.notifier);

    final currentRoute = GoRouter.of(context).routerDelegate.state.uri.path;

    final bool shouldIconChange;
    if (currentRoute.startsWith("/track-details")) {
      shouldIconChange =
          player.currentTrack == null && tracks.firstOrNull?.trackId == null
          ? false
          : player.currentTrack == tracks.firstOrNull?.trackId;
    } else if (currentRoute.startsWith("/album-details")) {
      shouldIconChange =
          player.albumId == null && tracks.firstOrNull?.albumId == null
          ? false
          : player.albumId == tracks.firstOrNull?.albumId;
    } else if (currentRoute.startsWith("/playlist-details") ||
        currentRoute.startsWith("/your-likes")) {
      shouldIconChange =
          player.playlistId == null && tracks.firstOrNull?.playlistId == null
          ? false
          : player.playlistId == tracks.firstOrNull?.playlistId;
    } else {
      shouldIconChange = false;
    }

    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: IconButton(
        onPressed: () async {
          await playerNotifier.setPlayerPlaylist(tracks);
        },
        icon: shouldIconChange
            ? Icon(switch (player.playButtonState) {
                PlayButtonState.playing => Icons.pause_circle,
                PlayButtonState.paused => Icons.play_circle,
                PlayButtonState.loading => Icons.hourglass_empty,
              })
            : Icon(Icons.play_circle),
        iconSize: 50,
      ),
    );
  }
}
