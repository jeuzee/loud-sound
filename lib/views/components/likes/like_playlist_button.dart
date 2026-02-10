import 'package:flutter/material.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/state/likes/providers/like_dislike_playlist_provider.dart';
import 'package:loud_sound/state/playlists/models/playlist.dart';
import 'package:loud_sound/views/components/likes/like_button.dart';

class LikePlaylistButton extends StatelessWidget {
  final Playlist playlist;

  const LikePlaylistButton({super.key, required this.playlist});

  @override
  Widget build(BuildContext context) {
    return LikeButton<Playlist>(
      item: playlist,
      itemId: playlist.playlistId,
      firebaseField: FirebaseFieldName.playlistId,
      toggleLike: (ref, request) {
        return ref
            .read(likeDislikePlaylistProvider.notifier)
            .toggleLike(request: request);
      },
    );
  }
}
