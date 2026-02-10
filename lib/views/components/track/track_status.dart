import 'package:flutter/material.dart';
import 'package:loud_sound/state/track_playing/models/play_button_state.dart';
import 'package:loud_sound/state/tracks/models/track.dart';
import 'package:loud_sound/utils/duration_formatter.dart';
import 'package:loud_sound/views/constants/app_colors.dart';
import 'package:loud_sound/views/constants/strings.dart';

class TrackStatus extends StatelessWidget {
  final String? currentTrack;
  final Track track;
  final PlayButtonState buttonState;

  const TrackStatus({
    super.key,
    required this.currentTrack,
    required this.track,
    required this.buttonState,
  });

  @override
  Widget build(BuildContext context) {
    if (currentTrack == track.trackId &&
        buttonState == PlayButtonState.playing) {
      return Text(
        Strings.nowPlaying,
        style: TextStyle(color: AppColors.primaryColor, fontSize: 14),
      );
    } else if (currentTrack == track.trackId &&
        buttonState == PlayButtonState.paused) {
      return Text(
        Strings.paused,
        style: TextStyle(color: Colors.grey, fontSize: 14),
      );
    }
    return Text(
      "${track.streams} • ${formatDuration(track.duration)}",
      style: const TextStyle(color: Colors.grey, fontSize: 14),
    );
  }
}
