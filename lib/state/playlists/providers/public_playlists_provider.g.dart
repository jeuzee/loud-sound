// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'public_playlists_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(publicPlaylists)
const publicPlaylistsProvider = PublicPlaylistsProvider._();

final class PublicPlaylistsProvider
    extends
        $FunctionalProvider<
          AsyncValue<Iterable<Playlist>>,
          Iterable<Playlist>,
          Stream<Iterable<Playlist>>
        >
    with
        $FutureModifier<Iterable<Playlist>>,
        $StreamProvider<Iterable<Playlist>> {
  const PublicPlaylistsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'publicPlaylistsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$publicPlaylistsHash();

  @$internal
  @override
  $StreamProviderElement<Iterable<Playlist>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<Iterable<Playlist>> create(Ref ref) {
    return publicPlaylists(ref);
  }
}

String _$publicPlaylistsHash() => r'dff14c6fe388a4fcf77a0c66ae3959e3ad04bdb3';
