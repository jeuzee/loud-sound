// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'specific_album_with_tracks_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(specificAlbumWithTracks)
const specificAlbumWithTracksProvider = SpecificAlbumWithTracksFamily._();

final class SpecificAlbumWithTracksProvider
    extends
        $FunctionalProvider<
          AsyncValue<AlbumWithTracks>,
          AlbumWithTracks,
          Stream<AlbumWithTracks>
        >
    with $FutureModifier<AlbumWithTracks>, $StreamProvider<AlbumWithTracks> {
  const SpecificAlbumWithTracksProvider._({
    required SpecificAlbumWithTracksFamily super.from,
    required AlbumTracksRequest super.argument,
  }) : super(
         retry: null,
         name: r'specificAlbumWithTracksProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$specificAlbumWithTracksHash();

  @override
  String toString() {
    return r'specificAlbumWithTracksProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<AlbumWithTracks> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<AlbumWithTracks> create(Ref ref) {
    final argument = this.argument as AlbumTracksRequest;
    return specificAlbumWithTracks(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SpecificAlbumWithTracksProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$specificAlbumWithTracksHash() =>
    r'3f8a0070c2853a3624ccab432be8579656b848b3';

final class SpecificAlbumWithTracksFamily extends $Family
    with
        $FunctionalFamilyOverride<Stream<AlbumWithTracks>, AlbumTracksRequest> {
  const SpecificAlbumWithTracksFamily._()
    : super(
        retry: null,
        name: r'specificAlbumWithTracksProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SpecificAlbumWithTracksProvider call(AlbumTracksRequest request) =>
      SpecificAlbumWithTracksProvider._(argument: request, from: this);

  @override
  String toString() => r'specificAlbumWithTracksProvider';
}
