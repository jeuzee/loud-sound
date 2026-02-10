// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tracks_by_search_term_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(tracksBySearchTerm)
const tracksBySearchTermProvider = TracksBySearchTermFamily._();

final class TracksBySearchTermProvider
    extends
        $FunctionalProvider<
          AsyncValue<Iterable<Track>>,
          Iterable<Track>,
          Stream<Iterable<Track>>
        >
    with $FutureModifier<Iterable<Track>>, $StreamProvider<Iterable<Track>> {
  const TracksBySearchTermProvider._({
    required TracksBySearchTermFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'tracksBySearchTermProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$tracksBySearchTermHash();

  @override
  String toString() {
    return r'tracksBySearchTermProvider'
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
    final argument = this.argument as String;
    return tracksBySearchTerm(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TracksBySearchTermProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$tracksBySearchTermHash() =>
    r'04af62e73e14860fe56b99afa4c26ec30849b5a4';

final class TracksBySearchTermFamily extends $Family
    with $FunctionalFamilyOverride<Stream<Iterable<Track>>, String> {
  const TracksBySearchTermFamily._()
    : super(
        retry: null,
        name: r'tracksBySearchTermProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  TracksBySearchTermProvider call(String searchTerm) =>
      TracksBySearchTermProvider._(argument: searchTerm, from: this);

  @override
  String toString() => r'tracksBySearchTermProvider';
}
