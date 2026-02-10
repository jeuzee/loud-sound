import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/state/theme/theme_provider.dart';
import 'package:loud_sound/state/tracks/models/track.dart';
import 'package:loud_sound/utils/duration_formatter.dart';
import 'package:loud_sound/views/components/cover/cover_thumbnail.dart';
import 'package:loud_sound/views/components/modals/track_options_bottom_sheet.dart';
import 'package:loud_sound/views/components/player/play_button.dart';
import 'package:loud_sound/views/components/texts/title_and_owner_name_texts.dart';
import 'package:loud_sound/views/constants/strings.dart';
import 'package:string_utilities/string_utilities.dart';

class TrackDetailsThumbnailView extends ConsumerWidget {
  final Track track;

  const TrackDetailsThumbnailView({super.key, required this.track});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    return Column(
      children: [
        Row(
          children: [
            CoverThumbnail(coverId: track.coverId, height: 125, width: 125),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TitleAndOwnerNameTexts(
                    title: track.trackName,
                    ownerName: track.ownerName,
                    titleSize: 18,
                    ownerSize: 16,
                  ),
                  Text(
                    "${track.streams} • ${formatDuration(track.duration)}",
                    style: const TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                ],
              ),
            ),
            PlayButton(tracks: [track]),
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
        Padding(
          padding: const EdgeInsets.only(top: 8.0, left: 8),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  Strings.description,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
                Text(
                  track.trackDescription.isBlank()
                      ? Strings.trackWithoutDescription
                      : track.trackDescription,
                  style: TextStyle(
                    fontWeight: FontWeight.normal,
                    color: theme.brightness == Brightness.dark
                        ? Colors.white
                        : Colors.black,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
