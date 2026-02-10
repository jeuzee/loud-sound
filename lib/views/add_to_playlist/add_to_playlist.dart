import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:loud_sound/state/auth/providers/user_id_provider.dart';
import 'package:loud_sound/state/covers/providers/default_cover_provider.dart';
import 'package:loud_sound/state/is_loading/providers/is_loading_provider.dart';
import 'package:loud_sound/state/playlists/providers/add_track_to_playlist_provider.dart';
import 'package:loud_sound/state/playlists/providers/selected_playlists_provider.dart';
import 'package:loud_sound/state/playlists/providers/user_playlists_provider.dart';
import 'package:loud_sound/state/theme/theme_provider.dart';
import 'package:loud_sound/state/tracks/models/track.dart';
import 'package:loud_sound/state/user_info/providers/user_info_provider.dart';
import 'package:loud_sound/utils/section_height_helper.dart';
import 'package:loud_sound/views/add_to_playlist/add_to_playlist_playlists_list_view.dart';
import 'package:loud_sound/views/components/animations/data_not_found_animation_view.dart';
import 'package:loud_sound/views/components/animations/error_animation_view.dart';
import 'package:loud_sound/views/components/animations/loading_animation_view.dart';
import 'package:loud_sound/views/components/loading/loading_screen.dart';
import 'package:loud_sound/views/components/modals/create_playlist_bottom_sheet.dart';
import 'package:loud_sound/views/components/section/section.dart';
import 'package:loud_sound/views/constants/section_type.dart';
import 'package:loud_sound/views/constants/strings.dart';

class AddToPlaylistView extends ConsumerStatefulWidget {
  final Track track;

  const AddToPlaylistView({super.key, required this.track});

  @override
  ConsumerState<AddToPlaylistView> createState() => _AddToPlaylistViewState();
}

class _AddToPlaylistViewState extends ConsumerState<AddToPlaylistView> {
  @override
  Widget build(BuildContext context) {
    final userId = ref.read(userIdProvider);
    final userInfoModel = ref.watch(userInfoModelProvider(userId!));
    final userPlaylists = ref.watch(
      userPlaylistsProvider(userId),
    );
    final defaultCover = ref.watch(defaultCoverProvider);
    final selectedPlaylists = ref.watch(selectedPlaylistsProvider);
    final addTrackToPlaylistNotifier = ref.read(
      addTrackToPlaylistProvider.notifier,
    );
    final theme = ref.watch(themeProvider);

    ref.listen(isLoadingProvider, (_, isLoading) {
      if (isLoading) {
        LoadingScreen.instance().show(context: context);
      } else {
        LoadingScreen.instance().hide();
      }
    });

    if (defaultCover.hasError || userInfoModel.hasError || !userInfoModel.hasValue) {
      return const ErrorAnimationView();
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(Strings.addToPlaylist),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: () async {
              bool isUploaded = false;
              for (String playlistId in selectedPlaylists) {
                isUploaded = await addTrackToPlaylistNotifier.addTrack(
                  track: widget.track,
                  playlistId: playlistId,
                );

                if (!isUploaded) {
                  return;
                }
              }
              ref.read(selectedPlaylistsProvider.notifier).clear();
              if (isUploaded && context.mounted) {
                context.pop();
              }
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            flex: 1,
            child: Padding(
              padding: EdgeInsets.zero,
              child: ListTile(
                minTileHeight: 60,
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (_) {
                      return CreatePlaylistBottomSheet(
                        userId: userId,
                        coverId: defaultCover.value!.coverId,
                        ownerName: userInfoModel.value!.displayName
                      );
                    },
                  );
                },
                leading: Icon(
                  Icons.add_box_rounded,
                  color: Colors.deepPurpleAccent,
                  size: 72,
                ),
                title: Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: Text(
                    textAlign: TextAlign.start,
                    Strings.createPlaylist,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: theme.brightness == Brightness.dark
                          ? Colors.white
                          : Colors.black,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 10,
            child: userPlaylists.when(
              data: (userPlaylists) {
                return Section(
                  title: Strings.playlists,
                  height: sectionHeightFor(
                    userPlaylists.length,
                    SectionLayout.addToPlaylistView,
                  ),
                  child: AddToPlaylistPlaylistsListView(
                    playlists: userPlaylists,
                  ),
                );
              },
              error: (error, stackTrace) {
                return const DataNotFoundAnimationView();
              },
              loading: () => const LoadingAnimationView(),
            ),
          ),
        ],
      ),
    );
  }
}
