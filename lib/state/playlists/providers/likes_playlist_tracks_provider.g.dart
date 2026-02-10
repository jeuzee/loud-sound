// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'likes_playlist_tracks_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(likesPlaylistTracks)
const likesPlaylistTracksProvider = LikesPlaylistTracksFamily._();

final class LikesPlaylistTracksProvider
    extends
        $FunctionalProvider<
          AsyncValue<Iterable<Track>>,
          Iterable<Track>,
          Stream<Iterable<Track>>
        >
    with $FutureModifier<Iterable<Track>>, $StreamProvider<Iterable<Track>> {
  const LikesPlaylistTracksProvider._({
    required LikesPlaylistTracksFamily super.from,
    required UserId super.argument,
  }) : super(
         retry: null,
         name: r'likesPlaylistTracksProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$likesPlaylistTracksHash();

  @override
  String toString() {
    return r'likesPlaylistTracksProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<Iterable<Track>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<Iterable<Track>> create(Ref ref) {
    final argument = this.argument as UserId;
    return likesPlaylistTracks(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is LikesPlaylistTracksProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$likesPlaylistTracksHash() =>
    r'14984057b8a2a7f03f8df604ec7f9fb3a1a204b0';

final class LikesPlaylistTracksFamily extends $Family
    with $FunctionalFamilyOverride<Stream<Iterable<Track>>, UserId> {
  const LikesPlaylistTracksFamily._()
    : super(
        retry: null,
        name: r'likesPlaylistTracksProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  LikesPlaylistTracksProvider call(UserId userId) =>
      LikesPlaylistTracksProvider._(argument: userId, from: this);

  @override
  String toString() => r'likesPlaylistTracksProvider';
}
