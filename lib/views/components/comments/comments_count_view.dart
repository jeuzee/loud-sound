import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/state/comments/providers/track_comments_count_provider.dart';
import 'package:loud_sound/typedef/track_id.dart';

import 'package:loud_sound/views/components/animations/small_error_animation_view.dart';
import 'package:loud_sound/views/constants/strings.dart';

class CommentsCountView extends ConsumerWidget {
  final TrackId trackId;

  const CommentsCountView({super.key, required this.trackId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final commentCount = ref.watch(trackCommentsCountProvider(trackId));
    return commentCount.when(
      data: (int commentsCount) {
        return Text("$commentsCount ${Strings.comments}");
      },
      error: (error, stackTrace) {
        return const SmallErrorAnimationView();
      },
      loading: () {
        return const Center(child: CircularProgressIndicator());
      },
    );
  }
}
