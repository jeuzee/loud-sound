import 'package:flutter/cupertino.dart';
import 'package:loud_sound/state/comments/models/comment.dart';
import 'package:loud_sound/views/components/comments/comment_tile.dart';

class CommentsColumn extends StatelessWidget {
  final Iterable<Comment> comments;

  const CommentsColumn({super.key, required this.comments});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: comments.map((comment) {
        return CommentTile(comment: comment);
      }).toList(),
    );
  }
}
