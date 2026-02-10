import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/state/auth/providers/user_id_provider.dart';
import 'package:loud_sound/state/playlists/providers/likes_playlist_provider.dart';
import 'package:loud_sound/state/playlists/providers/likes_playlist_tracks_provider.dart';
import 'package:loud_sound/state/theme/theme_provider.dart';
import 'package:loud_sound/utils/duration_formatter.dart';
import 'package:loud_sound/utils/section_height_helper.dart';
import 'package:loud_sound/views/components/animations/error_animation_view.dart';
import 'package:loud_sound/views/components/cover/cover_thumbnail.dart';
import 'package:loud_sound/views/components/player/play_button.dart';
import 'package:loud_sound/views/components/player/player.dart';
import 'package:loud_sound/views/components/section/no_data_section.dart';
import 'package:loud_sound/views/components/section/section.dart';
import 'package:loud_sound/views/components/track/tracks_list_view.dart';
import 'package:loud_sound/views/constants/section_type.dart';
import 'package:loud_sound/views/constants/strings.dart';

class YourLikesView extends ConsumerWidget {
  const YourLikesView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userId = ref.watch(userIdProvider);
    final playlistTracks = ref.watch(likesPlaylistTracksProvider(userId!));
    final likesPlaylist = ref.watch(likesPlaylistProvider(userId));

    final theme = ref.watch(themeProvider);

    return likesPlaylist.when(
      data: (likesPlaylist) {
        return playlistTracks.when(
          data: (playlistTracks) {
            return Stack(
              children: [
                Scaffold(
                  appBar: AppBar(title: const Text(Strings.yourLikes)),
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
                                    coverId: likesPlaylist.coverId,
                                    width: 100,
                                    height: 100,
                                  ),
                                  SizedBox(width: 16),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          Strings.yourLikes,
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color:
                                                theme.brightness ==
                                                    Brightness.dark
                                                ? Colors.white
                                                : Colors.black,
                                            fontSize: 18,
                                          ),
                                        ),
                                        Text(
                                          "${playlistTracks.length} ${Strings.tracks}, ${formatDuration(likesPlaylist.duration)}",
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
                                ],
                              ),
                            ),
                            playlistTracks.isNotEmpty
                                ? Section(
                                    title: Strings.playlistTrackList,
                                    height: sectionHeightFor(
                                      playlistTracks.length,
                                      SectionLayout.yourLikes,
                                    ),
                                    child: TracksListView(
                                      tracks: playlistTracks,
                                    ),
                                  )
                                : NoDataSection(
                                    title: Strings.playlistTrackList,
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
            return Center(
              child: SizedBox(
                width: 75,
                height: 75,
                child: const ErrorAnimationView(),
              ),
            );
          },
          loading: () {
            return Center(
              child: SizedBox(
                width: 75,
                height: 75,
                child: const CircularProgressIndicator(strokeWidth: 2),
              ),
            );
          },
        );
      },
      error: (error, stackTrace) {
        return Center(
          child: SizedBox(
            width: 75,
            height: 75,
            child: const ErrorAnimationView(),
          ),
        );
      },
      loading: () {
        return Center(
          child: SizedBox(
            width: 75,
            height: 75,
            child: const CircularProgressIndicator(strokeWidth: 2),
          ),
        );
      },
    );
  }
}
