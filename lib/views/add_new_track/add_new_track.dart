import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:loud_sound/state/auth/providers/user_id_provider.dart';
import 'package:loud_sound/state/covers/providers/default_cover_provider.dart';
import 'package:loud_sound/state/is_loading/providers/is_loading_provider.dart';
import 'package:loud_sound/state/theme/theme_provider.dart';
import 'package:loud_sound/state/track_settings/models/track_setting.dart';
import 'package:loud_sound/state/track_settings/providers/track_setting_provider.dart';
import 'package:loud_sound/state/track_upload/helpers/image_picker_helper.dart';
import 'package:loud_sound/state/track_upload/providers/image_upload_provider.dart';
import 'package:loud_sound/state/track_upload/providers/selected_cover_provider.dart';
import 'package:loud_sound/state/track_upload/providers/track_upload_provider.dart';
import 'package:loud_sound/state/user_info/providers/user_info_provider.dart';
import 'package:loud_sound/views/add_new_track/track_cover_preview.dart';
import 'package:loud_sound/views/components/animations/error_animation_view.dart';
import 'package:loud_sound/views/components/loading/loading_screen.dart';
import 'package:loud_sound/views/constants/strings.dart';

class AddNewTrackView extends ConsumerStatefulWidget {
  final File fileToAdd;

  const AddNewTrackView({super.key, required this.fileToAdd});

  @override
  ConsumerState<AddNewTrackView> createState() => _AddNewTrackViewState();
}

class _AddNewTrackViewState extends ConsumerState<AddNewTrackView> {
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

  @override
  Widget build(BuildContext context) {
    final trackSettings = ref.watch(trackSettingsProvider);
    final userId = ref.read(userIdProvider);
    final selectedCover = ref.watch(selectedCoverProvider);
    final userInfoModel = ref.watch(userInfoModelProvider(userId!));
    final defaultCover = ref.watch(defaultCoverProvider);
    final theme = ref.watch(themeProvider);
    ref.listen(isLoadingProvider, (_, isLoading) {
      if (isLoading) {
        LoadingScreen.instance().show(context: context);
      } else {
        LoadingScreen.instance().hide();
      }
    });

    if (userInfoModel.hasError || defaultCover.hasError) {
      return const ErrorAnimationView();
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(Strings.addTrackView),
        actions: [
          IconButton(
            icon: const Icon(Icons.send),
            onPressed: isAddButtonEnabled && userInfoModel.hasValue
                ? () async {
                    FocusManager.instance.primaryFocus?.unfocus();

                    final ownerName = userInfoModel.value!.displayName;

                    String trackCoverId;
                    if (selectedCover != null) {
                      trackCoverId =
                          await ref
                              .read(imageUploadProvider.notifier)
                              .upload(file: selectedCover, userId: userId) ??
                          '';
                    } else {
                      trackCoverId = defaultCover.value!.coverId;
                    }
                    final trackName = trackNameController.text;
                    final trackDescription = trackDescriptionController.text;
                    final isUploaded = await ref
                        .read(trackUploadProvider.notifier)
                        .upload(
                          file: widget.fileToAdd,
                          userId: userId,
                          trackName: trackName,
                          trackDescription: trackDescription,
                          coverId: trackCoverId,
                          trackSettings: trackSettings,
                          ownerName: ownerName,
                        );
                    if (isUploaded && context.mounted) {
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

            InkWell(
              onTap: () async {
                final File? file =
                    await ImagePickerHelper.pickImageFromGallery();
                if (file != null) {
                  ref.read(selectedCoverProvider.notifier).set(file);
                }
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    Strings.addCover,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: theme.brightness == Brightness.dark
                          ? Colors.white
                          : Colors.black,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(Icons.image),
                ],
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
