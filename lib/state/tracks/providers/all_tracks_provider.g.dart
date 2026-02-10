// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'all_tracks_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(allTracks)
const allTracksProvider = AllTracksProvider._();

final class AllTracksProvider
    extends
        $FunctionalProvider<
          AsyncValue<Iterable<Track>>,
          Iterable<Track>,
          Stream<Iterable<Track>>
        >
    with $FutureModifier<Iterable<Track>>, $StreamProvider<Iterable<Track>> {
  const AllTracksProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'allTracksProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$allTracksHash();

  @$internal
  @override
  $StreamProviderElement<Iterable<Track>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<Iterable<Track>> create(Ref ref) {
    return allTracks(ref);
  }
}

String _$allTracksHash() => r'e6d215050a74dbb6410fed375dfa2425c3bfec49';
