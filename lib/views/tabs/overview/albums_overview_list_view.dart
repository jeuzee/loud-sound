import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/state/albums/providers/albums_by_search_term_provider.dart';
import 'package:loud_sound/state/albums/providers/all_albums_provider.dart';
import 'package:loud_sound/utils/section_height_helper.dart';
import 'package:loud_sound/views/components/album/album_list_view.dart';
import 'package:loud_sound/views/components/animations/error_animation_view.dart';
import 'package:loud_sound/views/components/section/no_data_section.dart';

import 'package:loud_sound/views/components/section/section.dart';
import 'package:loud_sound/views/constants/section_type.dart';
import 'package:loud_sound/views/constants/strings.dart';
import 'package:string_utilities/string_utilities.dart';

class AlbumsOverviewListView extends ConsumerWidget {
  final String searchTerm;

  const AlbumsOverviewListView({super.key, required this.searchTerm});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final albumsBySearchTerm = ref.watch(
      albumsBySearchTermProvider(searchTerm),
    );
    final allAlbums = ref.watch(allAlbumsProvider);

    return albumsBySearchTerm.when(
      data: (albumsBySearchTerm) {
        if (searchTerm.isBlank()) {
          return allAlbums.when(
            data: (allAlbums) {
              if (allAlbums.isEmpty) {
                return const NoDataSection(title: Strings.albums);
              }
              return Section(
                title: Strings.albums,
                height: sectionHeightFor(
                  allAlbums.length,
                  SectionLayout.overview,
                ),
                child: AlbumsListView(albums: allAlbums),
              );
            },
            error: (error, stackTrace) {
              return const ErrorAnimationView();
            },
            loading: () {
              return const CircularProgressIndicator();
            },
          );
        } else if (searchTerm.isNotEmpty && albumsBySearchTerm.isNotEmpty) {
          return Section(
            title: Strings.albums,
            height: sectionHeightFor(
              albumsBySearchTerm.length,
              SectionLayout.overview,
            ),
            child: AlbumsListView(albums: albumsBySearchTerm),
          );
        }
        return const NoDataSection(title: Strings.albums);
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
