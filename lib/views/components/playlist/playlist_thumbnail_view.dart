import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/state/constants/image_constants.dart';
import 'package:loud_sound/state/playlists/models/playlist.dart';
import 'package:loud_sound/state/playlists/providers/playlist_tracks_provider.dart';
import 'package:loud_sound/views/components/animations/error_animation_view.dart';
import 'package:loud_sound/views/components/animations/loading_animation_view.dart';
import 'package:loud_sound/views/components/cover/cover_thumbnail.dart';
import 'package:loud_sound/views/components/modals/playlist_options_bottom_sheet.dart';
import 'package:loud_sound/views/components/texts/title_and_owner_name_texts.dart';
import 'package:loud_sound/views/constants/strings.dart';

class PlaylistThumbnailView extends ConsumerWidget {
  final Playlist playlist;
  final VoidCallback onTapped;

  const PlaylistThumbnailView({
    super.key,
    required this.playlist,
    required this.onTapped,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playlistTracks = ref.watch(
      playlistTracksProvider(playlist.playlistId),
    );

    return GestureDetector(
      onTap: onTapped,
      child: Row(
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
                TitleAndOwnerNameTexts(
                  title: playlist.playlistName,
                  ownerName: playlist.ownerName,
                ),
                playlistTracks.when(
                  data: (playlistTracks) {
                    return Text(
                      "${playlistTracks.length} ${Strings.tracks}",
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
          IconButton(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                builder: (_) {
                  return PlaylistOptionsBottomSheet(playlist: playlist);
                },
              );
            },
            icon: Icon(Icons.more_vert),
          ),
        ],
      ),
    );
  }
}
