// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'is_track_in_playlist_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(isTrackInPlaylist)
const isTrackInPlaylistProvider = IsTrackInPlaylistFamily._();

final class IsTrackInPlaylistProvider
    extends $FunctionalProvider<AsyncValue<bool>, bool, Stream<bool>>
    with $FutureModifier<bool>, $StreamProvider<bool> {
  const IsTrackInPlaylistProvider._({
    required IsTrackInPlaylistFamily super.from,
    required (PlaylistId, TrackId) super.argument,
  }) : super(
         retry: null,
         name: r'isTrackInPlaylistProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$isTrackInPlaylistHash();

  @override
  String toString() {
    return r'isTrackInPlaylistProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $StreamProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<bool> create(Ref ref) {
    final argument = this.argument as (PlaylistId, TrackId);
    return isTrackInPlaylist(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is IsTrackInPlaylistProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$isTrackInPlaylistHash() => r'56ae5633768d642643c40c8b9997454bb0ff6676';

final class IsTrackInPlaylistFamily extends $Family
    with $FunctionalFamilyOverride<Stream<bool>, (PlaylistId, TrackId)> {
  const IsTrackInPlaylistFamily._()
    : super(
        retry: null,
        name: r'isTrackInPlaylistProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  IsTrackInPlaylistProvider call(PlaylistId playlistId, TrackId trackId) =>
      IsTrackInPlaylistProvider._(argument: (playlistId, trackId), from: this);

  @override
  String toString() => r'isTrackInPlaylistProvider';
}
