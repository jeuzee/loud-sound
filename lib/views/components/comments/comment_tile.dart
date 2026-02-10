import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/state/auth/providers/user_id_provider.dart';
import 'package:loud_sound/state/comments/models/comment.dart';
import 'package:loud_sound/state/comments/providers/delete_comment_provider.dart';
import 'package:loud_sound/state/user_info/providers/user_info_provider.dart';
import 'package:loud_sound/views/components/animations/small_error_animation_view.dart';
import 'package:loud_sound/views/constants/strings.dart';
import 'package:loud_sound/views/dialogs/alert_dialog_model.dart';
import 'package:loud_sound/views/dialogs/delete_dialog.dart';

class CommentTile extends ConsumerWidget {
  final Comment comment;

  const CommentTile({super.key, required this.comment});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userInfo = ref.watch(userInfoModelProvider(comment.fromUserId));

    return userInfo.when(
      data: (userInfo) {
        final currentUserId = ref.read(userIdProvider);
        return ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 12),
          trailing: currentUserId == comment.fromUserId
              ? IconButton(
            onPressed: () async {
              final shouldDeleteComment = await displayDeleteDialog(
                context,
              );
              if (shouldDeleteComment) {
                await ref
                    .read(deleteCommentProvider.notifier)
                    .deleteComment(commentId: comment.commentId);
              }
            },
            icon: Icon(Icons.highlight_remove),
          )
              : null,
          title: Text(
            userInfo.displayName,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(comment.comment),
        );
      },
      error: (error, stackTrace) {
        return const SmallErrorAnimationView();
      },
      loading: () {
        return const Center(child: CircularProgressIndicator());
      },
    );
  }

  Future<bool> displayDeleteDialog(BuildContext context) async {
    return const DeleteDialog(
      titleOfObjectToDelete: Strings.comment,
    ).present(context).then((value) => value ?? false);
  }
}
