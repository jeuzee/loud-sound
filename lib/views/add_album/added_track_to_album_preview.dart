import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/state/tracks/models/track_to_add.dart';
import 'package:loud_sound/state/covers/providers/default_cover_provider.dart';
import 'package:loud_sound/state/track_upload/providers/selected_cover_provider.dart';
import 'package:loud_sound/utils/duration_formatter.dart';
import 'package:loud_sound/views/components/animations/small_error_animation_view.dart';
import 'package:loud_sound/views/components/texts/title_and_owner_name_texts.dart';

class AddedTrackToAlbumPreview extends ConsumerWidget {
  final TrackToAdd track;
  final String ownerName;

  const AddedTrackToAlbumPreview({
    super.key,
    required this.track,
    required this.ownerName,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCover = ref.watch(selectedCoverProvider);
    final defaultCover = ref.watch(defaultCoverProvider);

    return Row(
      children: [
        selectedCover != null
            ? ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(12),
                child: Image.file(
                  selectedCover,
                  width: 75,
                  height: 75,
                  fit: BoxFit.cover,
                ),
              )
            : defaultCover.when(
                data: (defaultCover) {
                  return ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(12),
                    child: Image.network(
                      defaultCover.thumbnailUrl,
                      fit: BoxFit.cover,
                    ),
                  );
                },
                error: (error, stackTrace) {
                  return const SizedBox(
                    width: 75,
                    height: 75,
                    child: SmallErrorAnimationView(),
                  );
                },
                loading: () {
                  return const SizedBox(
                    width: 75,
                    height: 75,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  );
                },
              ),
        SizedBox(width: 16),
        Expanded(
          child: TitleAndOwnerNameTexts(
            title: track.trackName,
            ownerName: ownerName,
          ),
        ),
        Text(
          formatDuration(track.trackDuration),
          style: const TextStyle(color: Colors.grey, fontSize: 14),
        ),
        SizedBox(width: 16),
      ],
    );
  }
}
