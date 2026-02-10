import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/state/tracks/providers/user_tracks_provider.dart';
import 'package:loud_sound/state/auth/providers/user_id_provider.dart';
import 'package:loud_sound/utils/section_height_helper.dart';
import 'package:loud_sound/views/components/animations/error_animation_view.dart';
import 'package:loud_sound/views/components/player/player.dart';
import 'package:loud_sound/views/components/section/no_data_section.dart';
import 'package:loud_sound/views/components/section/section.dart';
import 'package:loud_sound/views/components/track/tracks_list_view.dart';
import 'package:loud_sound/views/constants/section_type.dart';
import 'package:loud_sound/views/constants/strings.dart';

class YourTracksView extends ConsumerWidget {
  const YourTracksView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userId = ref.watch(userIdProvider);
    final userTracks = ref.watch(userTracksProvider(userId!));

    return userTracks.when(
      data: (userTracks) {
        return Stack(
          children: [
            Scaffold(
              appBar: AppBar(title: const Text(Strings.yourTracks)),
              body: Column(
                children: [
                  Expanded(
                    child: userTracks.isNotEmpty
                        ? Section(
                      title: Strings.yourTracks,
                      height: sectionHeightFor(
                        userTracks.length,
                        SectionLayout.yourTracks,
                      ),
                      child: TracksListView(tracks: userTracks),
                    )
                        : NoDataSection(title: Strings.tracks),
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
