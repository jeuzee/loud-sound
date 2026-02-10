import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:just_audio/just_audio.dart';
import 'package:loud_sound/state/tracks/models/track_to_add.dart';
import 'package:loud_sound/state/albums/providers/added_tracks_provider.dart';
import 'package:loud_sound/state/is_loading/providers/is_loading_provider.dart';
import 'package:loud_sound/state/track_settings/models/track_setting.dart';
import 'package:loud_sound/state/track_settings/providers/track_setting_provider.dart';
import 'package:loud_sound/state/track_upload/providers/selected_cover_provider.dart';
import 'package:loud_sound/views/add_new_track/track_cover_preview.dart';
import 'package:loud_sound/views/components/loading/loading_screen.dart';
import 'package:loud_sound/views/constants/strings.dart';

class AddTrackToAlbumView extends ConsumerStatefulWidget {
  final File fileToAdd;

  const AddTrackToAlbumView({super.key, required this.fileToAdd});

  @override
  ConsumerState<AddTrackToAlbumView> createState() =>
      _AddTrackToAlbumViewState();
}

class _AddTrackToAlbumViewState extends ConsumerState<AddTrackToAlbumView> {
  late final TextEditingController trackNameController;
  late final TextEditingController trackDescriptionController;
  bool isAddButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    trackNameController = TextEditingController();
    trackNameController.addListener(_updatePostButtonState);
    trackDescriptionController = TextEditingController();
  }

  @override
  void dispose() {
    trackNameController.dispose();
    trackDescriptionController.dispose();
    super.dispose();
  }

  void _updatePostButtonState() {
    setState(() {
      isAddButtonEnabled = trackNameController.text.isNotEmpty;
    });
  }

  Future<Duration> _getAudioDuration(File file) async {
    final player = AudioPlayer();

    try {
      await player.setFilePath(file.path);
      return player.duration ?? Duration.zero;
    } finally {
      await player.dispose();
    }
  }

  @override
  Widget build(BuildContext context) {
    final trackSettings = ref.watch(trackSettingsProvider);
    final selectedCover = ref.watch(selectedCoverProvider);

    ref.listen(isLoadingProvider, (_, isLoading) {
      if (isLoading) {
        LoadingScreen.instance().show(context: context);
      } else {
        LoadingScreen.instance().hide();
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(Strings.addTrackToAlbumView),
        actions: [
          IconButton(
            icon: const Icon(Icons.send),
            onPressed: isAddButtonEnabled
                ? () async {
                    FocusManager.instance.primaryFocus?.unfocus();

                    final trackName = trackNameController.text;
                    final trackDescription = trackDescriptionController.text;
                    final trackDuration = await _getAudioDuration(widget.fileToAdd);
                    final trackToAdd = TrackToAdd(
                      file: widget.fileToAdd,
                      trackName: trackName,
                      trackDescription: trackDescription,
                      trackSettings: trackSettings,
                      trackDuration: trackDuration.inSeconds
                    );
                    ref.read(addedTracksProvider.notifier).add(trackToAdd);
                    if (context.mounted) {
                      context.pop();
                    }
                  }
                : null,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [TrackCoverPreview(selectedCover: selectedCover)],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: trackNameController,
                decoration: const InputDecoration(
                  labelText: Strings.pleaseWriteYourTrackNameHere,
                ),
                autofocus: true,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: trackDescriptionController,
                decoration: const InputDecoration(
                  labelText: Strings.writeYourDescriptionHere,
                ),
                autofocus: true,
              ),
            ),
            ...TrackSetting.values.map(
              (TrackSetting trackSetting) => ListTile(
                title: Text(trackSetting.title),
                subtitle: Text(trackSetting.description),
                leading: Switch(
                  value: trackSettings[trackSetting] ?? false,
                  onChanged: (value) {
                    ref
                        .read(trackSettingsProvider.notifier)
                        .setSetting(trackSetting, value);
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
