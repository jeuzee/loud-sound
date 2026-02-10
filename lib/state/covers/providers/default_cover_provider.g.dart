// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'default_cover_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(defaultCover)
const defaultCoverProvider = DefaultCoverProvider._();

final class DefaultCoverProvider
    extends $FunctionalProvider<AsyncValue<Cover>, Cover, Stream<Cover>>
    with $FutureModifier<Cover>, $StreamProvider<Cover> {
  const DefaultCoverProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'defaultCoverProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$defaultCoverHash();

  @$internal
  @override
  $StreamProviderElement<Cover> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<Cover> create(Ref ref) {
    return defaultCover(ref);
  }
}

String _$defaultCoverHash() => r'3536e0f3568107f9c40d59ccc0ed66d69113e56b';
