import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/state/constants/image_constants.dart';
import 'package:loud_sound/state/playlists/models/playlist.dart';
import 'package:loud_sound/state/playlists/providers/playlist_tracks_provider.dart';
import 'package:loud_sound/state/theme/theme_provider.dart';
import 'package:loud_sound/views/components/animations/error_animation_view.dart';
import 'package:loud_sound/views/components/animations/loading_animation_view.dart';
import 'package:loud_sound/views/components/cover/cover_thumbnail.dart';
import 'package:loud_sound/views/constants/strings.dart';

class AddToPlaylistPlaylistThumbnailView extends ConsumerWidget {
  final Playlist playlist;
  final bool added;

  const AddToPlaylistPlaylistThumbnailView({
    super.key,
    required this.playlist,
    required this.added,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playlistTracks = ref.watch(
      playlistTracksProvider(playlist.playlistId),
    );
    final theme = ref.watch(themeProvider);

    return Row(
      children: [
        CoverThumbnail(
          coverId: playlist.coverId,
          height: ImageConstants.imageThumbnailHeightDouble,
          width: ImageConstants.imageThumbnailWidthDouble,
        ),
        SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                playlist.playlistName,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: theme.brightness == Brightness.dark
                      ? Colors.white
                      : Colors.black,
                  fontSize: 14,
                ),
              ),
              playlistTracks.when(
                data: (playlistTracks) {
                  final tracksAmount = added
                      ? playlistTracks.length + 1
                      : playlistTracks.length;
                  return Text(
                    "$tracksAmount ${Strings.tracks}",
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  );
                },
                error: (error, stackTrace) {
                  return const ErrorAnimationView();
                },
                loading: () {
                  return const LoadingAnimationView();
                },
              ),
            ],
          ),
        ),
        added ? Icon(Icons.check_circle) : Icon(Icons.check_circle_outline),
      ],
    );
  }
}
