import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/state/likes/providers/likes_count_provider.dart';
import 'package:loud_sound/views/components/animations/small_error_animation_view.dart';
import 'package:loud_sound/views/constants/strings.dart';

class LikesCountView extends ConsumerWidget {
  final String itemId;
  final String whereFieldName;

  const LikesCountView({super.key, required this.itemId, required this.whereFieldName});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final likeCount = ref.watch(likesCountProvider(whereFieldName, itemId));
    return likeCount.when(
      data: (int likesCount) {
        final personOrPeople = likesCount == 1
            ? Strings.person
            : Strings.people;
        final likesText = '$likesCount $personOrPeople ${Strings.likedThis}';
        return Text(likesText);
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
