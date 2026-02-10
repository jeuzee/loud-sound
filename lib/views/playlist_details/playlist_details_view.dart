import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/state/playlists/models/playlist.dart';
import 'package:loud_sound/state/playlists/providers/playlist_tracks_provider.dart';
import 'package:loud_sound/state/user_info/providers/can_user_delete_provider.dart';
import 'package:loud_sound/utils/duration_formatter.dart';
import 'package:loud_sound/utils/section_height_helper.dart';
import 'package:loud_sound/views/components/animations/error_animation_view.dart';
import 'package:loud_sound/views/components/cover/cover_thumbnail.dart';
import 'package:loud_sound/views/components/likes/like_playlist_button.dart';
import 'package:loud_sound/views/components/likes/likes_count_view.dart';
import 'package:loud_sound/views/components/modals/playlist_options_bottom_sheet.dart';
import 'package:loud_sound/views/components/player/play_button.dart';
import 'package:loud_sound/views/components/player/player.dart';
import 'package:loud_sound/views/components/section/section.dart';
import 'package:loud_sound/views/components/texts/title_and_owner_name_texts.dart';
import 'package:loud_sound/views/components/track/tracks_list_view.dart';
import 'package:loud_sound/views/constants/section_type.dart';
import 'package:loud_sound/views/constants/strings.dart';

class PlaylistDetailsView extends ConsumerWidget {
  final Playlist playlist;

  const PlaylistDetailsView({super.key, required this.playlist});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playlistTracks = ref.watch(
      playlistTracksProvider(playlist.playlistId),
    );

    final canDeletePlaylist = ref.watch(canUserDeleteProvider(playlist.userId));

    return playlistTracks.when(
      data: (playlistTracks) {
        return Stack(
          children: [
            Scaffold(
              appBar: AppBar(title: const Text(Strings.playlistDetails)),
              body: Column(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0),
                          child: Row(
                            children: [
                              CoverThumbnail(
                                coverId: playlist.coverId,
                                width: 100,
                                height: 100,
                              ),
                              SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TitleAndOwnerNameTexts(
                                      title: playlist.playlistName,
                                      ownerName: playlist.ownerName,
                                    ),
                                    Text(
                                      "${playlistTracks.length} ${Strings
                                          .tracks}, ${formatDuration(
                                          playlist.duration)}",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              PlayButton(tracks: playlistTracks.toList()),
                              ?canDeletePlaylist.value == true
                                  ? Padding(
                                padding: const EdgeInsets.only(
                                  right: 8.0,
                                ),
                                child: IconButton(
                                  onPressed: () {
                                    showModalBottomSheet(
                                      context: context,
                                      builder: (_) {
                                        return PlaylistOptionsBottomSheet(
                                          playlist: playlist,
                                        );
                                      },
                                    );
                                  },
                                  icon: Icon(Icons.more_vert),
                                ),
                              )
                                  : null,
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0, top: 8),
                          child: Row(
                            children: [
                              LikePlaylistButton(playlist: playlist),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: LikesCountView(
                                  itemId: playlist.playlistId,
                                  whereFieldName: FirebaseFieldName.playlistId,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Section(
                          title: Strings.playlistTrackList,
                          height: sectionHeightFor(
                            playlistTracks.length,
                            SectionLayout.playlistDetails,
                          ),
                          child: TracksListView(tracks: playlistTracks),
                        ),
                      ],
                    ),
                  ),
                  const Align(
                    heightFactor: 0.8,
                    alignment: Alignment.bottomCenter,
                    child: Player(),
                  ),
                ],
              ),
            ),
          ],
        );
      },
      error: (error, stackTrace) {
        return const ErrorAnimationView();
      },
      loading: () {
        return const CircularProgressIndicator();
      },
    );
  }
}
