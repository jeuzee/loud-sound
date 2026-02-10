import 'dart:collection';

import 'package:loud_sound/state/track_settings/models/track_setting.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'track_setting_provider.g.dart';

@riverpod
class TrackSettings extends _$TrackSettings {
  @override
  Map<TrackSetting, bool> build() {
    return UnmodifiableMapView({
      for (final setting in TrackSetting.values) setting: true,
    });
  }

  void setSetting(TrackSetting setting, bool value) {
    final bool? existingValue = state[setting];
    if (existingValue == null || existingValue == value) {
      return;
    }
    state = Map.unmodifiable(Map.from(state)..[setting] = value);
  }
}
