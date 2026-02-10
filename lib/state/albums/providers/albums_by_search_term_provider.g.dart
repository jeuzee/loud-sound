// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'albums_by_search_term_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(albumsBySearchTerm)
const albumsBySearchTermProvider = AlbumsBySearchTermFamily._();

final class AlbumsBySearchTermProvider
    extends
        $FunctionalProvider<
          AsyncValue<Iterable<Album>>,
          Iterable<Album>,
          Stream<Iterable<Album>>
        >
    with $FutureModifier<Iterable<Album>>, $StreamProvider<Iterable<Album>> {
  const AlbumsBySearchTermProvider._({
    required AlbumsBySearchTermFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'albumsBySearchTermProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$albumsBySearchTermHash();

  @override
  String toString() {
    return r'albumsBySearchTermProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<Iterable<Album>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<Iterable<Album>> create(Ref ref) {
    final argument = this.argument as String;
    return albumsBySearchTerm(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AlbumsBySearchTermProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$albumsBySearchTermHash() =>
    r'6a44b41b012e6e8512f5842b761988c219668f66';

final class AlbumsBySearchTermFamily extends $Family
    with $FunctionalFamilyOverride<Stream<Iterable<Album>>, String> {
  const AlbumsBySearchTermFamily._()
    : super(
        retry: null,
        name: r'albumsBySearchTermProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AlbumsBySearchTermProvider call(String searchTerm) =>
      AlbumsBySearchTermProvider._(argument: searchTerm, from: this);

  @override
  String toString() => r'albumsBySearchTermProvider';
}
