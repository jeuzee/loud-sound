import 'package:audio_video_progress_bar/audio_video_progress_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/state/theme/theme_provider.dart';
import 'package:loud_sound/state/track_playing/models/play_button_state.dart';
import 'package:loud_sound/state/track_playing/models/repeat_button_state.dart';
import 'package:loud_sound/state/track_playing/providers/track_playing_provider.dart';

class Player extends ConsumerWidget {
  const Player({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final player = ref.watch(trackPlayingProvider);
    final playerNotifier = ref.read(trackPlayingProvider.notifier);
    final theme = ref.watch(themeProvider);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        boxShadow: const [BoxShadow(blurRadius: 8, color: Colors.black26)],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ProgressBar(
            progress: player.progress.current,
            buffered: player.progress.buffered,
            total: player.progress.total,
            onSeek: (duration) {
              playerNotifier.seek(duration);
            },
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                icon: Icon(
                  switch (player.repeatButtonState) {
                    RepeatButtonState.off => Icons.repeat,
                    RepeatButtonState.repeatSong => Icons.repeat_one,
                    RepeatButtonState.repeatPlaylist => Icons.repeat,
                  },
                  color: player.repeatButtonState == RepeatButtonState.off
                      ? Colors.grey
                      : theme.brightness == Brightness.dark
                      ? Colors.white
                      : Colors.black,
                ),
                onPressed: () async {
                  await playerNotifier.onRepeatButtonPressed();
                },
              ),
              IconButton(
                icon: Icon(
                  Icons.skip_previous,
                  color: player.isFirst ? Colors.grey : theme.brightness == Brightness.dark
                      ? Colors.white
                      : Colors.black,
                ),
                onPressed: () async {
                  player.isFirst ? null : await playerNotifier.previous();
                },
              ),
              IconButton(
                icon: Icon(switch (player.playButtonState) {
                  PlayButtonState.playing => Icons.pause,
                  PlayButtonState.paused => Icons.play_arrow,
                  PlayButtonState.loading => Icons.hourglass_empty,
                }),
                onPressed: () async {
                  switch (player.playButtonState) {
                    case PlayButtonState.playing:
                      playerNotifier.pause();
                      break;
                    case PlayButtonState.paused:
                      if (player.playlist.isEmpty) {
                        break;
                      }
                      await playerNotifier.playTrack(player.playlist.first);
                      break;
                    default:
                      break;
                  }
                },
              ),
              IconButton(
                icon: Icon(
                  Icons.skip_next,
                  color: player.isLast ? Colors.grey : theme.brightness == Brightness.dark
                      ? Colors.white
                      : Colors.black,
                ),
                onPressed: () async {
                  player.isLast ? null : await playerNotifier.next();
                },
              ),
              IconButton(
                icon: Icon(
                  Icons.shuffle,
                  color: player.isShuffleEnabled ? theme.brightness == Brightness.dark
                      ? Colors.white
                      : Colors.black : Colors.grey,
                ),
                onPressed: playerNotifier.toggleShuffle,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
