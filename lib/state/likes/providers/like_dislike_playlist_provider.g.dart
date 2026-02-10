// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'like_dislike_playlist_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LikeDislikePlaylist)
const likeDislikePlaylistProvider = LikeDislikePlaylistProvider._();

final class LikeDislikePlaylistProvider
    extends $NotifierProvider<LikeDislikePlaylist, IsLoading> {
  const LikeDislikePlaylistProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'likeDislikePlaylistProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$likeDislikePlaylistHash();

  @$internal
  @override
  LikeDislikePlaylist create() => LikeDislikePlaylist();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IsLoading value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IsLoading>(value),
    );
  }
}

String _$likeDislikePlaylistHash() =>
    r'ed375514cd02be36fe21623868d68c8c025dce42';

abstract class _$LikeDislikePlaylist extends $Notifier<IsLoading> {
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
