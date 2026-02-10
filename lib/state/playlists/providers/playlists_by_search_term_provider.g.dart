// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'playlists_by_search_term_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(playlistsBySearchTerm)
const playlistsBySearchTermProvider = PlaylistsBySearchTermFamily._();

final class PlaylistsBySearchTermProvider
    extends
        $FunctionalProvider<
          AsyncValue<Iterable<Playlist>>,
          Iterable<Playlist>,
          Stream<Iterable<Playlist>>
        >
    with
        $FutureModifier<Iterable<Playlist>>,
        $StreamProvider<Iterable<Playlist>> {
  const PlaylistsBySearchTermProvider._({
    required PlaylistsBySearchTermFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'playlistsBySearchTermProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$playlistsBySearchTermHash();

  @override
  String toString() {
    return r'playlistsBySearchTermProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<Iterable<Playlist>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<Iterable<Playlist>> create(Ref ref) {
    final argument = this.argument as String;
    return playlistsBySearchTerm(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is PlaylistsBySearchTermProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$playlistsBySearchTermHash() =>
    r'60407d0af4e338184f6fa35fdec4fb50f63e3663';

final class PlaylistsBySearchTermFamily extends $Family
    with $FunctionalFamilyOverride<Stream<Iterable<Playlist>>, String> {
  const PlaylistsBySearchTermFamily._()
    : super(
        retry: null,
        name: r'playlistsBySearchTermProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  PlaylistsBySearchTermProvider call(String searchTerm) =>
      PlaylistsBySearchTermProvider._(argument: searchTerm, from: this);

  @override
  String toString() => r'playlistsBySearchTermProvider';
}
