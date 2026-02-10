// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'playlist_tracks_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(playlistTracks)
const playlistTracksProvider = PlaylistTracksFamily._();

final class PlaylistTracksProvider
    extends
        $FunctionalProvider<
          AsyncValue<Iterable<Track>>,
          Iterable<Track>,
          Stream<Iterable<Track>>
        >
    with $FutureModifier<Iterable<Track>>, $StreamProvider<Iterable<Track>> {
  const PlaylistTracksProvider._({
    required PlaylistTracksFamily super.from,
    required PlaylistId super.argument,
  }) : super(
         retry: null,
         name: r'playlistTracksProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$playlistTracksHash();

  @override
  String toString() {
    return r'playlistTracksProvider'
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
    final argument = this.argument as PlaylistId;
    return playlistTracks(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is PlaylistTracksProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$playlistTracksHash() => r'd1cc03944e4a64f21e2794642b2001f041f3197b';

final class PlaylistTracksFamily extends $Family
    with $FunctionalFamilyOverride<Stream<Iterable<Track>>, PlaylistId> {
  const PlaylistTracksFamily._()
    : super(
        retry: null,
        name: r'playlistTracksProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  PlaylistTracksProvider call(PlaylistId playlistId) =>
      PlaylistTracksProvider._(argument: playlistId, from: this);

  @override
  String toString() => r'playlistTracksProvider';
}
