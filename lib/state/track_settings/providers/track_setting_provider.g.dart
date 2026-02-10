// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'track_setting_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(TrackSettings)
const trackSettingsProvider = TrackSettingsProvider._();

final class TrackSettingsProvider
    extends $NotifierProvider<TrackSettings, Map<TrackSetting, bool>> {
  const TrackSettingsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'trackSettingsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$trackSettingsHash();

  @$internal
  @override
  TrackSettings create() => TrackSettings();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<TrackSetting, bool> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<TrackSetting, bool>>(value),
    );
  }
}

String _$trackSettingsHash() => r'6f2fb17174703973346134e4e0df437d769b5f60';

abstract class _$TrackSettings extends $Notifier<Map<TrackSetting, bool>> {
  Map<TrackSetting, bool> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<Map<TrackSetting, bool>, Map<TrackSetting, bool>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Map<TrackSetting, bool>, Map<TrackSetting, bool>>,
              Map<TrackSetting, bool>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
