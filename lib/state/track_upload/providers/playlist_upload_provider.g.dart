// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'playlist_upload_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PlaylistUpload)
const playlistUploadProvider = PlaylistUploadProvider._();

final class PlaylistUploadProvider
    extends $NotifierProvider<PlaylistUpload, IsLoading> {
  const PlaylistUploadProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'playlistUploadProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$playlistUploadHash();

  @$internal
  @override
  PlaylistUpload create() => PlaylistUpload();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IsLoading value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IsLoading>(value),
    );
  }
}

String _$playlistUploadHash() => r'0cfbc4ff80196889c26a3656d8217b996193e8ec';

abstract class _$PlaylistUpload extends $Notifier<IsLoading> {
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
