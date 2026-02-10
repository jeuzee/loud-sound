import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:loud_sound/state/theme/theme_provider.dart';
import 'package:loud_sound/state/tracks/models/track_to_add.dart';
import 'package:loud_sound/state/albums/providers/added_tracks_provider.dart';
import 'package:loud_sound/state/auth/providers/user_id_provider.dart';
import 'package:loud_sound/state/covers/providers/default_cover_provider.dart';
import 'package:loud_sound/state/is_loading/providers/is_loading_provider.dart';
import 'package:loud_sound/state/track_upload/helpers/audio_picker_helper.dart';
import 'package:loud_sound/state/track_upload/helpers/image_picker_helper.dart';
import 'package:loud_sound/state/track_upload/providers/album_upload_provider.dart';
import 'package:loud_sound/state/track_upload/providers/image_upload_provider.dart';
import 'package:loud_sound/state/track_upload/providers/selected_cover_provider.dart';
import 'package:loud_sound/state/track_upload/providers/track_upload_provider.dart';
import 'package:loud_sound/state/user_info/providers/user_info_provider.dart';
import 'package:loud_sound/utils/duration_formatter.dart';
import 'package:loud_sound/views/add_album/added_track_to_album_preview.dart';
import 'package:loud_sound/views/add_new_track/track_cover_preview.dart';
import 'package:loud_sound/views/components/animations/error_animation_view.dart';
import 'package:loud_sound/views/components/loading/loading_screen.dart';
import 'package:loud_sound/views/constants/strings.dart';

class AddAlbumView extends ConsumerStatefulWidget {
  const AddAlbumView({super.key});

  @override
  ConsumerState<AddAlbumView> createState() => _AddAlbumViewState();
}

class _AddAlbumViewState extends ConsumerState<AddAlbumView> {
  late final TextEditingController albumNameController;
  bool isAddButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    albumNameController = TextEditingController();
    albumNameController.addListener(_updatePostButtonState);
  }

  @override
  void dispose() {
    albumNameController.dispose();
    super.dispose();
  }

  void _updatePostButtonState() {
    setState(() {
      isAddButtonEnabled = albumNameController.text.isNotEmpty;
    });
  }

  int _getTotalDuration(List<TrackToAdd> tracksToAdd) {
    var totalDurationInSeconds = 0;
    for (var track in tracksToAdd) {
      totalDurationInSeconds += track.trackDuration;
    }

    return totalDurationInSeconds;
  }

  @override
  Widget build(BuildContext context) {
    final userId = ref.read(userIdProvider);
    final selectedCover = ref.watch(selectedCoverProvider);
    final userInfoModel = ref.watch(userInfoModelProvider(userId!));
    final defaultCover = ref.watch(defaultCoverProvider);
    final addedTracks = ref.watch(addedTracksProvider);
    final theme = ref.watch(themeProvider);
    ref.listen(isLoadingProvider, (_, isLoading) {
      if (isLoading) {
        LoadingScreen.instance().show(context: context);
      } else {
        LoadingScreen.instance().hide();
      }
    });

    if (userInfoModel.hasError ||
        defaultCover.hasError ||
        !userInfoModel.hasValue) {
      return const ErrorAnimationView();
    }

    final ownerName = userInfoModel.value!.displayName;

    return Scaffold(
      appBar: AppBar(
        title: Text(Strings.addAlbumView),
        actions: [
          IconButton(
            icon: const Icon(Icons.send),
            onPressed: isAddButtonEnabled && addedTracks.isNotEmpty
                ? () async {
                    FocusManager.instance.primaryFocus?.unfocus();

                    String albumCoverId;
                    if (selectedCover != null) {
                      albumCoverId =
                          await ref
                              .read(imageUploadProvider.notifier)
                              .upload(file: selectedCover, userId: userId) ??
                          '';
                    } else {
                      albumCoverId = defaultCover.value!.coverId;
                    }

                    final albumName = albumNameController.text;
                    final albumId = await ref
                        .read(albumUploadProvider.notifier)
                        .upload(
                      albumName: albumName,
                      coverId: albumCoverId,
                      userId: userId,
                      duration: _getTotalDuration(addedTracks),
                      ownerName: ownerName
                    );


                    if (albumId != null) {
                      for (var track in addedTracks) {
                        final isTrackAdded = await ref
                            .read(trackUploadProvider.notifier)
                            .upload(
                              albumId: albumId,
                              file: track.file,
                              trackName: track.trackName,
                              trackDescription: track.trackDescription,
                              coverId: albumCoverId,
                              trackSettings: track.trackSettings,
                              userId: userId,
                              ownerName: ownerName,
                            );
                        if (!isTrackAdded) return;
                      }
                    }

                    if (albumId != null && context.mounted) {
                      context.pop();
                    }
                  }
                : null,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Center(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 25,
                children: [
                  TrackCoverPreview(selectedCover: selectedCover),
                  Column(
                    children: [
                      SizedBox(height: 25),
                      InkWell(
                        onTap: () async {
                          final File? file =
                              await ImagePickerHelper.pickImageFromGallery();
                          if (file != null) {
                            ref.read(selectedCoverProvider.notifier).set(file);
                          }
                        },
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              Strings.addCover,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                                color: theme.brightness == Brightness.dark
                                    ? Colors.white
                                    : Colors.black,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Icon(Icons.image),
                          ],
                        ),
                      ),
                      SizedBox(height: 25),
                      InkWell(
                        onTap: () async {
                          final File? file =
                              await AudioPickerHelper.pickAudioFromFiles();
                          if (file != null && context.mounted) {
                            context.push("/add-track-to-album", extra: file);
                          }
                        },
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              Strings.addTrack,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                                color: theme.brightness == Brightness.dark
                                    ? Colors.white
                                    : Colors.black,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Icon(Icons.music_video_outlined),
                          ],
                        ),
                      ),
                      SizedBox(height: 25),
                      Text(
                        "${addedTracks.length} songs, ${formatDuration(_getTotalDuration(addedTracks))}",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: albumNameController,
                decoration: const InputDecoration(
                  labelText: Strings.pleaseWriteYourAlbumNameHere,
                ),
                autofocus: true,
              ),
            ),
            ...addedTracks.map(
              (track) => Padding(
                padding: const EdgeInsets.all(8),
                child: AddedTrackToAlbumPreview(
                  track: track,
                  ownerName: ownerName,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
