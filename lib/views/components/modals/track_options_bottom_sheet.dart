import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:loud_sound/state/auth/providers/user_id_provider.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/state/likes/models/like_dislike_request.dart';
import 'package:loud_sound/state/likes/providers/like_dislike_track_provider.dart';
import 'package:loud_sound/state/playlists/providers/remove_track_from_playlist_provider.dart';
import 'package:loud_sound/state/tracks/models/track.dart';
import 'package:loud_sound/state/tracks/providers/delete_track_provider.dart';
import 'package:loud_sound/state/user_info/providers/can_user_delete_provider.dart';
import 'package:loud_sound/views/components/likes/like_icon.dart';
import 'package:loud_sound/views/constants/strings.dart';
import 'package:loud_sound/views/dialogs/alert_dialog_model.dart';
import 'package:loud_sound/views/dialogs/delete_dialog.dart';

class TrackOptionsBottomSheet extends ConsumerWidget {
  final Track track;

  const TrackOptionsBottomSheet({super.key, required this.track});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentRoute = GoRouter.of(context).routerDelegate.state.uri.path;

    final canDeleteTrack = ref.watch(canUserDeleteProvider(track.userId));

    final double heightMultiplier;
    if (currentRoute.startsWith("/track-details")) {
      heightMultiplier = canDeleteTrack.value == true ? 0.25 : 0.15;
    } else if (currentRoute.startsWith("/playlist-details")) {
      heightMultiplier = canDeleteTrack.value == true ? 0.35 : 0.25;
    } else {
      heightMultiplier = canDeleteTrack.value == true ? 0.30 : 0.25;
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
            ListTile(
              leading: Icon(Icons.playlist_add),
              title: Text(Strings.addToPlaylist),
              onTap: () {
                Navigator.pop(context);
                if (context.mounted) {
                  context.push("/add-to-playlist", extra: track);
                }
              },
            ),
            ListTile(
              leading: LikeIcon(
                firebaseField: FirebaseFieldName.trackId,
                itemId: track.trackId,
              ),
              title: Text(Strings.like),
              onTap: () {
                final userId = ref.read(userIdProvider);
                if (userId == null) return;
                ref
                    .read(likeDislikeTrackProvider.notifier)
                    .toggleLike(
                      request: LikeDislikeRequest<Track>(
                        item: track,
                        likedBy: userId,
                      ),
                    );

                if (currentRoute.startsWith("/your-likes")) {
                  Navigator.pop(context);
                }
              },
            ),
            if (!currentRoute.startsWith("/track-details"))
              ListTile(
                leading: Icon(Icons.comment),
                title: Text(Strings.comments),
                onTap: () {
                  Navigator.pop(context);
                  if (context.mounted) {
                    context.push("/track-details", extra: track);
                  }
                },
              ),
            if (currentRoute.startsWith("/playlist-details") &&
                canDeleteTrack.value == true)
              ListTile(
                leading: Icon(Icons.playlist_remove),
                title: Text(Strings.removeFromPlaylist),
                onTap: () async {
                  var isTrackRemoved = await ref
                      .read(removeTrackFromPlaylistProvider.notifier)
                      .removeTrack(track: track, playlistId: track.playlistId!);
                  if (isTrackRemoved && context.mounted) {
                    context.pop();
                  }
                },
              ),
            if (canDeleteTrack.value == true)
              ListTile(
                leading: Icon(Icons.delete),
                title: Text(Strings.delete),
                onTap: () async {
                  final shouldDeleteTrack = await const DeleteDialog(
                    titleOfObjectToDelete: Strings.track,
                  ).present(context);
                  if (shouldDeleteTrack ?? false) {
                    var isTrackDeleted = await ref
                        .read(deleteTrackProvider.notifier)
                        .deleteTrack(track: track);
                    if (isTrackDeleted && context.mounted) {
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
