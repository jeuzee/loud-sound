// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'likes_playlist_cover_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(likesPlaylistCover)
const likesPlaylistCoverProvider = LikesPlaylistCoverProvider._();

final class LikesPlaylistCoverProvider
    extends $FunctionalProvider<AsyncValue<Cover>, Cover, Stream<Cover>>
    with $FutureModifier<Cover>, $StreamProvider<Cover> {
  const LikesPlaylistCoverProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'likesPlaylistCoverProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$likesPlaylistCoverHash();

  @$internal
  @override
  $StreamProviderElement<Cover> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<Cover> create(Ref ref) {
    return likesPlaylistCover(ref);
  }
}

String _$likesPlaylistCoverHash() =>
    r'08df72966c4939ec15350757bac3d5f0de5d4102';
