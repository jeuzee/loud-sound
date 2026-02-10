import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:loud_sound/state/albums/models/album.dart';
import 'package:loud_sound/state/albums/providers/delete_album_provider.dart';
import 'package:loud_sound/state/auth/providers/user_id_provider.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/state/likes/models/like_dislike_request.dart';
import 'package:loud_sound/state/likes/providers/like_dislike_album_provider.dart';
import 'package:loud_sound/state/user_info/providers/can_user_delete_provider.dart';
import 'package:loud_sound/views/components/likes/like_icon.dart';
import 'package:loud_sound/views/constants/strings.dart';
import 'package:loud_sound/views/dialogs/alert_dialog_model.dart';
import 'package:loud_sound/views/dialogs/delete_dialog.dart';

class AlbumOptionsBottomSheet extends ConsumerWidget {
  final Album album;

  const AlbumOptionsBottomSheet({super.key, required this.album});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentRoute = GoRouter.of(context).routerDelegate.state.uri.path;

    final canDeleteAlbum = ref.watch(canUserDeleteProvider(album.userId));

    final double heightMultiplier;

    if (canDeleteAlbum.value == true &&
        !currentRoute.startsWith("/album-details")) {
      heightMultiplier = 0.25;
    } else {
      heightMultiplier = 0.15;
    }

    return SafeArea(
      child: SizedBox(
        height: MediaQuery.of(context).size.height * heightMultiplier,
        child: Column(
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[400],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            if (!currentRoute.startsWith("/album-details"))
              ListTile(
                leading: Icon(Icons.library_music_rounded),
                title: Text(Strings.albumTrackList),
                onTap: () {
                  Navigator.pop(context);
                  if (context.mounted) {
                    context.push("/album-details", extra: album);
                  }
                },
              ),
            ListTile(
              leading: LikeIcon(
                firebaseField: FirebaseFieldName.albumId,
                itemId: album.albumId,
              ),
              title: Text(Strings.like),
              onTap: () {
                final userId = ref.read(userIdProvider);
                if (userId == null) return;
                ref
                    .read(likeDislikeAlbumProvider.notifier)
                    .toggleLike(
                      request: LikeDislikeRequest<Album>(
                        item: album,
                        likedBy: userId,
                      ),
                    );
                if (currentRoute.startsWith("/liked-albums")) {
                  Navigator.pop(context);
                }
              },
            ),
            if (canDeleteAlbum.value == true)
              ListTile(
                leading: Icon(Icons.delete),
                title: Text(Strings.delete),
                onTap: () async {
                  final shouldDeleteAlbum = await const DeleteDialog(
                    titleOfObjectToDelete: Strings.album,
                  ).present(context);
                  if (shouldDeleteAlbum ?? false) {
                    var isAlbumDeleted = await ref
                        .read(deleteAlbumProvider.notifier)
                        .deleteAlbum(album: album);
                    if (isAlbumDeleted && context.mounted) {
                      Navigator.pop(context);
                      GoRouter.of(context).pop();
                    }
                  }
                },
              ),
          ],
        ),
      ),
    );
  }
}
