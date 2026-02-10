// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'liked_playlists_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(likedPlaylists)
const likedPlaylistsProvider = LikedPlaylistsFamily._();

final class LikedPlaylistsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Playlist>>,
          List<Playlist>,
          Stream<List<Playlist>>
        >
    with $FutureModifier<List<Playlist>>, $StreamProvider<List<Playlist>> {
  const LikedPlaylistsProvider._({
    required LikedPlaylistsFamily super.from,
    required UserId super.argument,
  }) : super(
         retry: null,
         name: r'likedPlaylistsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$likedPlaylistsHash();

  @override
  String toString() {
    return r'likedPlaylistsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<Playlist>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Playlist>> create(Ref ref) {
    final argument = this.argument as UserId;
    return likedPlaylists(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is LikedPlaylistsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$likedPlaylistsHash() => r'8da1c1479cdbfd7ec17ef02552d4e003fb11906a';

final class LikedPlaylistsFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<Playlist>>, UserId> {
  const LikedPlaylistsFamily._()
    : super(
        retry: null,
        name: r'likedPlaylistsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  LikedPlaylistsProvider call(UserId userId) =>
      LikedPlaylistsProvider._(argument: userId, from: this);

  @override
  String toString() => r'likedPlaylistsProvider';
}
