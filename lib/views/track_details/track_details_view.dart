import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/state/auth/providers/user_id_provider.dart';
import 'package:loud_sound/state/comments/models/track_comments_request.dart';
import 'package:loud_sound/state/comments/providers/send_comment_provider.dart';
import 'package:loud_sound/state/comments/providers/track_comments_provider.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/state/theme/theme_provider.dart';
import 'package:loud_sound/state/tracks/models/track.dart';
import 'package:loud_sound/views/components/animations/error_animation_view.dart';
import 'package:loud_sound/views/components/animations/loading_animation_view.dart';
import 'package:loud_sound/views/components/comments/comments_column.dart';
import 'package:loud_sound/views/components/comments/comments_count_view.dart';
import 'package:loud_sound/views/components/likes/like_track_button.dart';
import 'package:loud_sound/views/components/likes/likes_count_view.dart';
import 'package:loud_sound/views/components/track/track_date_view.dart';
import 'package:loud_sound/views/components/track/track_details_thumbnail.dart';
import 'package:loud_sound/views/constants/app_colors.dart';
import 'package:loud_sound/views/constants/strings.dart';

class TrackDetailsView extends ConsumerStatefulWidget {
  final Track track;

  const TrackDetailsView({super.key, required this.track});

  @override
  ConsumerState<TrackDetailsView> createState() => _TrackDetailsViewState();
}

class _TrackDetailsViewState extends ConsumerState<TrackDetailsView> {
  late TextEditingController commentController;
  bool hasText = false;
  late TrackCommentsRequest request;

  @override
  void initState() {
    super.initState();
    commentController = TextEditingController();
    request = TrackCommentsRequest(trackId: widget.track.trackId, limit: 30);

    commentController.addListener(() {
      setState(() {
        hasText = commentController.text.isNotEmpty;
      });
    });
  }

  @override
  void dispose() {
    commentController.dispose();
    super.dispose();
  }

  void _submitComment() async {
    final userId = ref.read(userIdProvider);
    if (userId == null) return;

    final isSent = await ref
        .read(sendCommentProvider.notifier)
        .sendComment(
          userId: userId,
          trackId: widget.track.trackId,
          comment: commentController.text,
        );

    if (isSent) {
      commentController.clear();
      FocusManager.instance.primaryFocus?.unfocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    final trackComments = ref.watch(trackCommentsProvider(request));
    final theme = ref.watch(themeProvider);

    return Scaffold(
      appBar: AppBar(title: const Text(Strings.trackDetails)),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TrackDetailsThumbnailView(track: widget.track),
                trackComments.when(
                  data: (trackComments) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            LikeTrackButton(track: widget.track),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: LikesCountView(
                                itemId: widget.track.trackId,
                                whereFieldName: FirebaseFieldName.trackId,
                              ),
                            ),
                            const Spacer(),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: CommentsCountView(
                                trackId: widget.track.trackId,
                              ),
                            ),
                          ],
                        ),
                        TrackDateView(dateTime: widget.track.createdAt!),
                        Divider(
                          color: theme.brightness == Brightness.dark
                              ? Colors.white
                              : Colors.black,
                        ),
                        SizedBox(
                          height: 480,
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                widget.track.allowComments
                                    ? CommentsColumn(comments: trackComments)
                                    : const Text(Strings.commentsDisabled),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                  error: (error, stackTrace) {
                    return const ErrorAnimationView();
                  },
                  loading: () {
                    return const LoadingAnimationView();
                  },
                ),
              ],
            ),
          ),
          if (widget.track.allowComments)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Align(
                alignment: Alignment.bottomCenter,
                child: TextField(
                  onSubmitted: (_) {
                    if (hasText) {
                      _submitComment();
                    }
                  },
                  controller: commentController,
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(32)),
                      borderSide: BorderSide(
                        color: theme.brightness == Brightness.dark
                            ? Colors.white
                            : Colors.black,
                        width: 3,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(32)),
                      borderSide: BorderSide(
                        color: AppColors.primaryColor!,
                        width: 3,
                      ),
                    ),
                    hintText: Strings.writeYourCommentHere,
                    suffixIcon: IconButton(
                      onPressed: () {
                        if (hasText) {
                          _submitComment();
                        }
                      },
                      icon: Icon(
                        Icons.send,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
