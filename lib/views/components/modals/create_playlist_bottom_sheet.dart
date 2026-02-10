import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:loud_sound/state/track_upload/providers/playlist_upload_provider.dart';
import 'package:loud_sound/typedef/cover_id.dart';
import 'package:loud_sound/typedef/user_id.dart';
import 'package:loud_sound/views/constants/strings.dart';

class CreatePlaylistBottomSheet extends ConsumerStatefulWidget {
  final UserId userId;
  final CoverId coverId;
  final String ownerName;

  const CreatePlaylistBottomSheet({
    super.key,
    required this.userId,
    required this.coverId,
    required this.ownerName
  });

  @override
  ConsumerState<CreatePlaylistBottomSheet> createState() =>
      _CreatePlaylistBottomSheetState();
}

class _CreatePlaylistBottomSheetState
    extends ConsumerState<CreatePlaylistBottomSheet> {
  late final TextEditingController playlistNameController;
  bool isPrivate = false;
  bool isSaveButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    playlistNameController = TextEditingController();
    playlistNameController.addListener(_updatePostButtonState);
  }

  @override
  void dispose() {
    playlistNameController.dispose();
    super.dispose();
  }

  void _updatePostButtonState() {
    setState(() {
      isSaveButtonEnabled = playlistNameController.text.isNotEmpty;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.25,
        child: Column(
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[400],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Expanded(
                    child: Text(
                      Strings.createPlaylist,
                      textAlign: TextAlign.start,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[700],
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: isSaveButtonEnabled
                        ? () async {
                            final playlistName = playlistNameController.text;
                            final playlistId = await ref
                                .read(playlistUploadProvider.notifier)
                                .upload(
                                  userId: widget.userId,
                                  coverId: widget.coverId,
                                  playlistName: playlistName,
                                  duration: 0,
                                  isPrivate: isPrivate,
                                  ownerName: widget.ownerName,
                                );
                            if (playlistId != null && context.mounted) {
                              playlistNameController.clear();
                              isPrivate = false;
                              Navigator.pop(context);
                            }
                          }
                        : null,
                    child: const Text(Strings.save),
                  ),
                ],
              ),
            ),

            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: playlistNameController,
                decoration: const InputDecoration(
                  labelText: Strings.pleaseWriteYourPlaylistTitle,
                ),
                autofocus: true,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListTile(
                title: Text(Strings.makePrivate),
                trailing: Switch(
                  value: isPrivate,
                  onChanged: (bool value) {
                    setState(() {
                      isPrivate = value;
                    });
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
