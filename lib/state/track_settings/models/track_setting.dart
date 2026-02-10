import 'package:loud_sound/state/track_settings/constants/constants.dart';

enum TrackSetting {
  allowComments(
    title: Constants.allowCommentsTitle,
    description: Constants.allowCommentsDescription,
    storageKey: Constants.allowCommentsStorageKey,
  );

  final String title;
  final String description;

  // firebase storage key
  final String storageKey;

  const TrackSetting({
    required this.title,
    required this.description,
    required this.storageKey,
  });

  static TrackSetting? fromKey(String key) {
    switch (key) {
      case Constants.allowCommentsStorageKey:
        return TrackSetting.allowComments;
      default:
        return null;
    }
  }

  // Conversion from TrackSetting to JSON key
  String toKey() {
    return storageKey;
  }
}
