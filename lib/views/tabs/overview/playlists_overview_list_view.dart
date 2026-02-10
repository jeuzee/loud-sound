import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/state/playlists/providers/playlists_by_search_term_provider.dart';
import 'package:loud_sound/state/playlists/providers/public_playlists_provider.dart';
import 'package:loud_sound/utils/section_height_helper.dart';
import 'package:loud_sound/views/components/playlist/playlist_list_view.dart';
import 'package:loud_sound/views/components/animations/error_animation_view.dart';
import 'package:loud_sound/views/components/section/no_data_section.dart';

import 'package:loud_sound/views/components/section/section.dart';
import 'package:loud_sound/views/constants/section_type.dart';
import 'package:loud_sound/views/constants/strings.dart';
import 'package:string_utilities/string_utilities.dart';

class PlaylistsOverviewListView extends ConsumerWidget {
  final String searchTerm;

  const PlaylistsOverviewListView({super.key, required this.searchTerm});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playlistsBySearchTerm = ref.watch(
      playlistsBySearchTermProvider(searchTerm),
    );
    final allPlaylists = ref.watch(publicPlaylistsProvider);

    return playlistsBySearchTerm.when(
      data: (playlistsBySearchTerm) {
        if (searchTerm.isBlank()) {
          return allPlaylists.when(
            data: (allPlaylists) {
              if (allPlaylists.isEmpty) {
                return const NoDataSection(title: Strings.playlists);
              }
              return Section(
                title: Strings.playlists,
                height: sectionHeightFor(
                  allPlaylists.length,
                  SectionLayout.overview,
                ),
                child: PlaylistsListView(playlists: allPlaylists),
              );
            },
            error: (error, stackTrace) {
              return const ErrorAnimationView();
            },
            loading: () {
              return const CircularProgressIndicator();
            },
          );
        } else if (searchTerm.isNotEmpty && playlistsBySearchTerm.isNotEmpty) {
          return Section(
            title: Strings.playlists,
            height: sectionHeightFor(
              playlistsBySearchTerm.length,
              SectionLayout.overview,
            ),
            child: PlaylistsListView(playlists: playlistsBySearchTerm),
          );
        }
        return const NoDataSection(title: Strings.playlists);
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
