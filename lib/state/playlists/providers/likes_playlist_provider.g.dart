// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'likes_playlist_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(likesPlaylist)
const likesPlaylistProvider = LikesPlaylistFamily._();

final class LikesPlaylistProvider
    extends
        $FunctionalProvider<AsyncValue<Playlist>, Playlist, Stream<Playlist>>
    with $FutureModifier<Playlist>, $StreamProvider<Playlist> {
  const LikesPlaylistProvider._({
    required LikesPlaylistFamily super.from,
    required UserId super.argument,
  }) : super(
         retry: null,
         name: r'likesPlaylistProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$likesPlaylistHash();

  @override
  String toString() {
    return r'likesPlaylistProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<Playlist> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<Playlist> create(Ref ref) {
    final argument = this.argument as UserId;
    return likesPlaylist(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is LikesPlaylistProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$likesPlaylistHash() => r'2fe3fb84078dcebbbc8b7f2642af2860a8ff4e1e';

final class LikesPlaylistFamily extends $Family
    with $FunctionalFamilyOverride<Stream<Playlist>, UserId> {
  const LikesPlaylistFamily._()
    : super(
        retry: null,
        name: r'likesPlaylistProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  LikesPlaylistProvider call(UserId userId) =>
      LikesPlaylistProvider._(argument: userId, from: this);

  @override
  String toString() => r'likesPlaylistProvider';
}
