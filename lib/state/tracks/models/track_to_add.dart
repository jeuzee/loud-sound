import 'dart:io';

import 'package:flutter/material.dart';
import 'package:loud_sound/state/track_settings/models/track_setting.dart';

@immutable
class TrackToAdd {
  final File file;
  final String trackName;
  final String trackDescription;
  final Map<TrackSetting, bool> trackSettings;
  final int trackDuration;

  const TrackToAdd({
    required this.file,
    required this.trackName,
    required this.trackDescription,
    required this.trackSettings,
    required this.trackDuration
  });
}
