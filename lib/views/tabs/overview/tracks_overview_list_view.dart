import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/state/tracks/providers/all_tracks_provider.dart';
import 'package:loud_sound/state/tracks/providers/tracks_by_search_term_provider.dart';
import 'package:loud_sound/utils/section_height_helper.dart';
import 'package:loud_sound/views/components/animations/error_animation_view.dart';
import 'package:loud_sound/views/components/section/no_data_section.dart';
import 'package:loud_sound/views/components/section/section.dart';
import 'package:loud_sound/views/components/track/tracks_list_view.dart';
import 'package:loud_sound/views/constants/section_type.dart';
import 'package:loud_sound/views/constants/strings.dart';
import 'package:string_utilities/string_utilities.dart';

class TracksOverviewListView extends ConsumerWidget {
  final String searchTerm;

  const TracksOverviewListView({super.key, required this.searchTerm});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tracksBySearchTerm = ref.watch(
      tracksBySearchTermProvider(searchTerm),
    );
    final allTracks = ref.watch(allTracksProvider);

    return tracksBySearchTerm.when(
      data: (tracksBySearchTerm) {
        if (searchTerm.isBlank()) {
          return allTracks.when(
            data: (allTracks) {
              if (allTracks.isEmpty) {
                return const NoDataSection(title: Strings.tracks);
              }
              return Section(
                title: Strings.tracks,
                height: sectionHeightFor(
                  allTracks.length,
                  SectionLayout.overview,
                ),
                child: TracksListView(tracks: allTracks),
              );
            },
            error: (error, stackTrace) {
              return const ErrorAnimationView();
            },
            loading: () {
              return const CircularProgressIndicator();
            },
          );
        } else if (searchTerm.isNotEmpty && tracksBySearchTerm.isNotEmpty) {
          return Section(
            title: Strings.tracks,
            height: sectionHeightFor(
              tracksBySearchTerm.length,
              SectionLayout.overview,
            ),
            child: TracksListView(tracks: tracksBySearchTerm),
          );
        }
        return const NoDataSection(title: Strings.tracks);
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
