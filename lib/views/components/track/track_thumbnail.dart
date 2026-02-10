import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/state/constants/image_constants.dart';
import 'package:loud_sound/state/track_playing/providers/track_playing_provider.dart';
import 'package:loud_sound/state/tracks/models/track.dart';
import 'package:loud_sound/views/components/cover/cover_thumbnail.dart';
import 'package:loud_sound/views/components/modals/track_options_bottom_sheet.dart';
import 'package:loud_sound/views/components/texts/title_and_owner_name_texts.dart';
import 'package:loud_sound/views/components/track/track_status.dart';

class TrackThumbnailView extends ConsumerWidget {
  final Track track;
  final VoidCallback onTapped;

  const TrackThumbnailView({
    super.key,
    required this.track,
    required this.onTapped,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trackPlaying = ref.watch(trackPlayingProvider);

    return GestureDetector(
      onTap: onTapped,
      child: Row(
        children: [
          CoverThumbnail(
            coverId: track.coverId,
            height: ImageConstants.imageThumbnailHeightDouble,
            width: ImageConstants.imageThumbnailWidthDouble,
          ),
          SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TitleAndOwnerNameTexts(
                  title: track.trackName,
                  ownerName: track.ownerName,
                ),
                TrackStatus(
                  currentTrack: trackPlaying.currentTrack,
                  track: track,
                  buttonState: trackPlaying.playButtonState,
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                builder: (_) {
                  return TrackOptionsBottomSheet(track: track);
                },
              );
            },
            icon: Icon(Icons.more_vert),
          ),
        ],
      ),
    );
  }
}
