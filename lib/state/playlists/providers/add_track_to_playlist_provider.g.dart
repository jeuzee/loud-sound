// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_track_to_playlist_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AddTrackToPlaylist)
const addTrackToPlaylistProvider = AddTrackToPlaylistProvider._();

final class AddTrackToPlaylistProvider
    extends $NotifierProvider<AddTrackToPlaylist, IsLoading> {
  const AddTrackToPlaylistProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'addTrackToPlaylistProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$addTrackToPlaylistHash();

  @$internal
  @override
  AddTrackToPlaylist create() => AddTrackToPlaylist();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IsLoading value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IsLoading>(value),
    );
  }
}

String _$addTrackToPlaylistHash() =>
    r'a19474c539e9c58747f9ac1c8922c10a50dcfc39';

abstract class _$AddTrackToPlaylist extends $Notifier<IsLoading> {
  IsLoading build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<IsLoading, IsLoading>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<IsLoading, IsLoading>,
              IsLoading,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
