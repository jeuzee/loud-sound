import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:loud_sound/state/auth/providers/user_id_provider.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/state/likes/models/like_dislike_request.dart';
import 'package:loud_sound/state/likes/providers/like_dislike_playlist_provider.dart';
import 'package:loud_sound/state/playlists/models/playlist.dart';
import 'package:loud_sound/state/playlists/providers/delete_playlist_provider.dart';
import 'package:loud_sound/state/user_info/providers/can_user_delete_provider.dart';
import 'package:loud_sound/views/components/likes/like_icon.dart';
import 'package:loud_sound/views/constants/strings.dart';
import 'package:loud_sound/views/dialogs/alert_dialog_model.dart';
import 'package:loud_sound/views/dialogs/delete_dialog.dart';

class PlaylistOptionsBottomSheet extends ConsumerWidget {
  final Playlist playlist;

  const PlaylistOptionsBottomSheet({super.key, required this.playlist});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentRoute = GoRouter.of(context).routerDelegate.state.uri.path;

    final canDeletePlaylist = ref.watch(canUserDeleteProvider(playlist.userId));

    final double heightMultiplier;

    if (canDeletePlaylist.value == true &&
        !currentRoute.startsWith("/playlist-details")) {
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
            if (!currentRoute.startsWith("/playlist-details"))
              ListTile(
                leading: Icon(Icons.library_music_rounded),
                title: Text(Strings.playlistTrackList),
                onTap: () {
                  Navigator.pop(context);
                  if (context.mounted) {
                    context.push("/playlist-details", extra: playlist);
                  }
                },
              ),
            ListTile(
              leading: LikeIcon(
                firebaseField: FirebaseFieldName.playlistId,
                itemId: playlist.playlistId,
              ),
              title: Text(Strings.like),
              onTap: () {
                final userId = ref.read(userIdProvider);
                if (userId == null) return;
                ref
                    .read(likeDislikePlaylistProvider.notifier)
                    .toggleLike(
                      request: LikeDislikeRequest<Playlist>(
                        item: playlist,
                        likedBy: userId,
                      ),
                    );
                if (currentRoute.startsWith("/liked-playlists")) {
                  Navigator.pop(context);
                }
              },
            ),
            if (canDeletePlaylist.value == true)
              ListTile(
                leading: Icon(Icons.delete),
                title: Text(Strings.delete),
                onTap: () async {
                  final shouldDeletePlaylist = await const DeleteDialog(
                    titleOfObjectToDelete: Strings.playlist,
                  ).present(context);
                  if (shouldDeletePlaylist ?? false) {
                    var isPlaylistDeleted = await ref
                        .read(deletePlaylistProvider.notifier)
                        .deletePlaylist(playlist: playlist);
                    if (isPlaylistDeleted && context.mounted) {
                      context.pop();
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
