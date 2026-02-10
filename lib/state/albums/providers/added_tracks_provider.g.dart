// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'added_tracks_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AddedTracks)
const addedTracksProvider = AddedTracksProvider._();

final class AddedTracksProvider
    extends $NotifierProvider<AddedTracks, List<TrackToAdd>> {
  const AddedTracksProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'addedTracksProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$addedTracksHash();

  @$internal
  @override
  AddedTracks create() => AddedTracks();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<TrackToAdd> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<TrackToAdd>>(value),
    );
  }
}

String _$addedTracksHash() => r'd77c0070b5c88a54265f03911a0e2c80ecb98e1f';

abstract class _$AddedTracks extends $Notifier<List<TrackToAdd>> {
  List<TrackToAdd> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<List<TrackToAdd>, List<TrackToAdd>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<TrackToAdd>, List<TrackToAdd>>,
              List<TrackToAdd>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
