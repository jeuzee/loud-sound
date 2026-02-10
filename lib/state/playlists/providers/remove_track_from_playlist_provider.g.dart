// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'remove_track_from_playlist_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(RemoveTrackFromPlaylist)
const removeTrackFromPlaylistProvider = RemoveTrackFromPlaylistProvider._();

final class RemoveTrackFromPlaylistProvider
    extends $NotifierProvider<RemoveTrackFromPlaylist, IsLoading> {
  const RemoveTrackFromPlaylistProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'removeTrackFromPlaylistProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$removeTrackFromPlaylistHash();

  @$internal
  @override
  RemoveTrackFromPlaylist create() => RemoveTrackFromPlaylist();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IsLoading value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IsLoading>(value),
    );
  }
}

String _$removeTrackFromPlaylistHash() =>
    r'6ba84812f01e19eedff1e562b0ee583484808a93';

abstract class _$RemoveTrackFromPlaylist extends $Notifier<IsLoading> {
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
