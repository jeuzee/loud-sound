import 'package:flutter/material.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/state/likes/providers/like_dislike_track_provider.dart';
import 'package:loud_sound/state/tracks/models/track.dart';
import 'package:loud_sound/views/components/likes/like_button.dart';

class LikeTrackButton extends StatelessWidget {
  final Track track;

  const LikeTrackButton({super.key, required this.track});

  @override
  Widget build(BuildContext context) {
    return LikeButton<Track>(
      item: track,
      itemId: track.trackId,
      firebaseField: FirebaseFieldName.trackId,
      toggleLike: (ref, request) {
        return ref
            .read(likeDislikeTrackProvider.notifier)
            .toggleLike(request: request);
      },
    );
  }
}
