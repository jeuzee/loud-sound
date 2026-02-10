import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/state/covers/providers/cover_by_id_provider.dart';
import 'package:loud_sound/typedef/cover_id.dart';
import 'package:loud_sound/views/components/animations/small_error_animation_view.dart';

class CoverThumbnail extends ConsumerWidget {
  final CoverId coverId;
  final double height;
  final double width;

  const CoverThumbnail({
    super.key,
    required this.coverId,
    required this.height,
    required this.width,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cover = ref.watch(coverByIdProvider(coverId));

    return cover.when(
      data: (playlistCover) {
        return ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(12),
          child: Image.network(
            playlistCover.thumbnailUrl,
            height: height,
            width: width,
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
    );
  }
}
