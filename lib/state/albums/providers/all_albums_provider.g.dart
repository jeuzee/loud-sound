// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'all_albums_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(allAlbums)
const allAlbumsProvider = AllAlbumsProvider._();

final class AllAlbumsProvider
    extends
        $FunctionalProvider<
          AsyncValue<Iterable<Album>>,
          Iterable<Album>,
          Stream<Iterable<Album>>
        >
    with $FutureModifier<Iterable<Album>>, $StreamProvider<Iterable<Album>> {
  const AllAlbumsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'allAlbumsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$allAlbumsHash();

  @$internal
  @override
  $StreamProviderElement<Iterable<Album>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<Iterable<Album>> create(Ref ref) {
    return allAlbums(ref);
  }
}

String _$allAlbumsHash() => r'c29be61dc75d800c02ad67cafe199e9268e2c9ec';
