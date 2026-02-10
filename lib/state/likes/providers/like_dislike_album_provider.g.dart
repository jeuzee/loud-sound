// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'like_dislike_album_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LikeDislikeAlbum)
const likeDislikeAlbumProvider = LikeDislikeAlbumProvider._();

final class LikeDislikeAlbumProvider
    extends $NotifierProvider<LikeDislikeAlbum, IsLoading> {
  const LikeDislikeAlbumProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'likeDislikeAlbumProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$likeDislikeAlbumHash();

  @$internal
  @override
  LikeDislikeAlbum create() => LikeDislikeAlbum();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IsLoading value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IsLoading>(value),
    );
  }
}

String _$likeDislikeAlbumHash() => r'8600db27564aa8f1d69e05722ff10f7d8d9a7372';

abstract class _$LikeDislikeAlbum extends $Notifier<IsLoading> {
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
