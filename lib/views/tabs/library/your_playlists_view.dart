import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/state/auth/providers/user_id_provider.dart';
import 'package:loud_sound/state/covers/providers/default_cover_provider.dart';
import 'package:loud_sound/state/playlists/providers/user_playlists_provider.dart';
import 'package:loud_sound/state/user_info/providers/user_info_provider.dart';
import 'package:loud_sound/utils/section_height_helper.dart';
import 'package:loud_sound/views/components/animations/error_animation_view.dart';
import 'package:loud_sound/views/components/modals/create_playlist_bottom_sheet.dart';
import 'package:loud_sound/views/components/player/player.dart';
import 'package:loud_sound/views/components/playlist/playlist_list_view.dart';
import 'package:loud_sound/views/components/section/no_data_section.dart';
import 'package:loud_sound/views/components/section/section.dart';
import 'package:loud_sound/views/constants/section_type.dart';
import 'package:loud_sound/views/constants/strings.dart';

class YourPlaylistsView extends ConsumerWidget {
  const YourPlaylistsView({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userId = ref.watch(userIdProvider);
    final userPlaylists = ref.watch(userPlaylistsProvider(userId!));

    final defaultCover = ref.watch(defaultCoverProvider);
    final userInfoModel = ref.watch(userInfoModelProvider(userId));

    return userPlaylists.when(
      data: (userPlaylists) {
        return Stack(
          children: [
            Scaffold(
              appBar: AppBar(
                title: const Text(Strings.yourPlaylists),
                actions: [
                  IconButton(
                    onPressed: () async {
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
                    icon: const Icon(Icons.add_circle_outline),
                  ),
                ],
              ),
              body: Column(
                children: [
                  Expanded(
                    child: userPlaylists.isNotEmpty
                        ? Section(
                      title: Strings.yourPlaylists,
                      height: sectionHeightFor(
                        userPlaylists.length,
                        SectionLayout.likedAndYourPlaylists,
                      ),
                      child: PlaylistsListView(playlists: userPlaylists),
                    )
                        : NoDataSection(title: Strings.yourPlaylists),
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
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        );
      },
    );
  }
}
