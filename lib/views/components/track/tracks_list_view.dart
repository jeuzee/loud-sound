import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/state/track_playing/providers/track_playing_provider.dart';
import 'package:loud_sound/state/tracks/models/track.dart';
import 'package:loud_sound/views/components/track/track_thumbnail.dart';

class TracksListView extends ConsumerWidget {
  final Iterable<Track> tracks;

  const TracksListView({super.key, required this.tracks});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playerNotifier = ref.read(trackPlayingProvider.notifier);

    return ListView.builder(
      padding: const EdgeInsets.all(8.0),
      itemCount: tracks.length,
      itemBuilder: (context, index) {
        final track = tracks.elementAt(index);
        return Padding(
          padding: const EdgeInsets.only(bottom: 8, left: 8),
          child: TrackThumbnailView(
            track: track,
            onTapped: () {
              playerNotifier.playTrack(track);
              // context.push(
              //   '/track-details',
              //   extra: track,
              // );
            },
          ),
        );
      },
    );
  }
}
