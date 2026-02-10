import 'package:flutter/material.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/state/likes/providers/like_dislike_album_provider.dart';
import 'package:loud_sound/state/albums/models/album.dart';
import 'package:loud_sound/views/components/likes/like_button.dart';

class LikeAlbumButton extends StatelessWidget {
  final Album album;

  const LikeAlbumButton({super.key, required this.album});

  @override
  Widget build(BuildContext context) {
    return LikeButton<Album>(
      item: album,
      itemId: album.albumId,
      firebaseField: FirebaseFieldName.albumId,
      toggleLike: (ref, request) {
        return ref
            .read(likeDislikeAlbumProvider.notifier)
            .toggleLike(request: request);
      },
    );
  }
}
