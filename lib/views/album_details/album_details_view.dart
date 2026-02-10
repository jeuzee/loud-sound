import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/state/albums/models/album.dart';
import 'package:loud_sound/state/albums/models/album_tracks_request.dart';
import 'package:loud_sound/state/albums/providers/specific_album_with_tracks_provider.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/state/user_info/providers/can_user_delete_provider.dart';
import 'package:loud_sound/utils/duration_formatter.dart';
import 'package:loud_sound/utils/section_height_helper.dart';
import 'package:loud_sound/views/components/animations/error_animation_view.dart';
import 'package:loud_sound/views/components/cover/cover_thumbnail.dart';
import 'package:loud_sound/views/components/likes/like_album_button.dart';
import 'package:loud_sound/views/components/likes/likes_count_view.dart';
import 'package:loud_sound/views/components/modals/album_options_bottom_sheet.dart';
import 'package:loud_sound/views/components/player/play_button.dart';
import 'package:loud_sound/views/components/player/player.dart';
import 'package:loud_sound/views/components/section/section.dart';
import 'package:loud_sound/views/components/texts/title_and_owner_name_texts.dart';
import 'package:loud_sound/views/components/track/tracks_list_view.dart';
import 'package:loud_sound/views/constants/section_type.dart';
import 'package:loud_sound/views/constants/strings.dart';

class AlbumDetailsView extends ConsumerWidget {
  final Album album;

  const AlbumDetailsView({super.key, required this.album});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final albumWithTracks = ref.watch(
      specificAlbumWithTracksProvider(
        AlbumTracksRequest(albumId: album.albumId),
      ),
    );
    final canDeleteAlbum = ref.watch(canUserDeleteProvider(album.userId));

    return albumWithTracks.when(
      data: (albumWithTracks) {
        return Stack(
          children: [
            Scaffold(
              appBar: AppBar(title: const Text(Strings.albumDetails)),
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
                                coverId: albumWithTracks.album.coverId,
                                height: 100,
                                width: 100,
                              ),
                              SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TitleAndOwnerNameTexts(
                                      title: albumWithTracks.album.albumName,
                                      ownerName: albumWithTracks.album.ownerName,
                                    ),
                                    Text(
                                      // for some reason album duration doesn't update when track deleted
                                      "${albumWithTracks.tracks.length} ${Strings.tracks}, ${formatDuration(albumWithTracks.album.duration)}",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              PlayButton(tracks: albumWithTracks.tracks.toList()),
                              ?canDeleteAlbum.value == true
                                  ? Padding(
                                      padding: const EdgeInsets.only(
                                        right: 8.0,
                                      ),
                                      child: IconButton(
                                        onPressed: () {
                                          showModalBottomSheet(
                                            context: context,
                                            builder: (_) {
                                              return AlbumOptionsBottomSheet(
                                                album: album,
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
                              LikeAlbumButton(album: albumWithTracks.album),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: LikesCountView(
                                  itemId: albumWithTracks.album.albumId,
                                  whereFieldName: FirebaseFieldName.albumId,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Section(
                          title: Strings.albumTrackList,
                          height: sectionHeightFor(
                            albumWithTracks.tracks.length,
                            SectionLayout.albumDetails,
                          ),
                          child: TracksListView(tracks: albumWithTracks.tracks),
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
