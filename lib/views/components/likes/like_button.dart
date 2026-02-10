import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/state/auth/providers/user_id_provider.dart';
import 'package:loud_sound/state/likes/models/like_dislike_request.dart';
import 'package:loud_sound/views/components/likes/like_icon.dart';

class LikeButton<T> extends ConsumerWidget {
  final T item;
  final String itemId;
  final String firebaseField;
  final Future<void> Function(WidgetRef ref, LikeDislikeRequest<T> request)
  toggleLike;

  const LikeButton({
    super.key,
    required this.item,
    required this.itemId,
    required this.firebaseField,
    required this.toggleLike,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return IconButton(
      icon: LikeIcon(firebaseField: firebaseField, itemId: itemId),
      onPressed: () {
        final userId = ref.read(userIdProvider);
        if (userId == null) {
          return;
        }
        toggleLike(ref, LikeDislikeRequest<T>(item: item, likedBy: userId));
      },
    );
  }
}
