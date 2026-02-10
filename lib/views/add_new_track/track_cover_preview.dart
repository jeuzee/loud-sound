import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/state/covers/providers/default_cover_provider.dart';
import 'package:loud_sound/views/components/animations/error_animation_view.dart';
import 'package:loud_sound/views/components/animations/loading_animation_view.dart';

class TrackCoverPreview extends ConsumerWidget {
  final File? selectedCover;

  const TrackCoverPreview({super.key, required this.selectedCover});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final defaultCover = ref.watch(defaultCoverProvider);

    if (selectedCover != null) {
      return Container(
        margin: EdgeInsetsGeometry.only(left: 25, right: 25),
        width: 150,
        height: 150,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          image: DecorationImage(
            fit: BoxFit.cover,
            image: FileImage(selectedCover!),
          ),
        ),
      );
    } else {
      return defaultCover.when(
        data: (defaultCover) {
          return Container(
            margin: EdgeInsetsGeometry.only(left: 25, right: 25),
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(
                fit: BoxFit.cover,
                image: NetworkImage(defaultCover.fileUrl),
              ),
            ),
          );
        },
        error: (error, stackTrace) {
          return const SizedBox(
            width: 150,
            height: 150,
            child: ErrorAnimationView(),
          );
        },
        loading: () {
          return const SizedBox(
            width: 150,
            height: 150,
            child: LoadingAnimationView(),
          );
        },
      );
    }
  }
}
