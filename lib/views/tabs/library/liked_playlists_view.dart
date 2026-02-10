import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/state/auth/providers/user_id_provider.dart';
import 'package:loud_sound/state/playlists/providers/liked_playlists_provider.dart';
import 'package:loud_sound/utils/section_height_helper.dart';
import 'package:loud_sound/views/components/animations/error_animation_view.dart';
import 'package:loud_sound/views/components/player/player.dart';
import 'package:loud_sound/views/components/playlist/playlist_list_view.dart';
import 'package:loud_sound/views/components/section/no_data_section.dart';
import 'package:loud_sound/views/components/section/section.dart';
import 'package:loud_sound/views/constants/section_type.dart';
import 'package:loud_sound/views/constants/strings.dart';

class LikedPlaylistsView extends ConsumerWidget {
  const LikedPlaylistsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userId = ref.watch(userIdProvider);
    final likedPlaylists = ref.watch(likedPlaylistsProvider(userId!));

    return likedPlaylists.when(
      data: (likedPlaylists) {
        return Stack(
          children: [
            Scaffold(
              appBar: AppBar(title: const Text(Strings.likedPlaylists)),
              body: Column(
                children: [
                  Expanded(
                    child: likedPlaylists.isNotEmpty
                        ? Section(
                            title: Strings.likedPlaylists,
                            height: sectionHeightFor(
                              likedPlaylists.length,
                              SectionLayout.likedAndYourPlaylists,
                            ),
                            child: PlaylistsListView(playlists: likedPlaylists),
                          )
                        : NoDataSection(title: Strings.likedPlaylists),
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
  }
}
