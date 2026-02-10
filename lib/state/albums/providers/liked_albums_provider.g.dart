// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'liked_albums_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(likedAlbums)
const likedAlbumsProvider = LikedAlbumsFamily._();

final class LikedAlbumsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Album>>,
          List<Album>,
          Stream<List<Album>>
        >
    with $FutureModifier<List<Album>>, $StreamProvider<List<Album>> {
  const LikedAlbumsProvider._({
    required LikedAlbumsFamily super.from,
    required UserId super.argument,
  }) : super(
         retry: null,
         name: r'likedAlbumsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$likedAlbumsHash();

  @override
  String toString() {
    return r'likedAlbumsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<Album>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Album>> create(Ref ref) {
    final argument = this.argument as UserId;
    return likedAlbums(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is LikedAlbumsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$likedAlbumsHash() => r'e0af32fa1aa5a4b8c19a50f2ddef9fea0e3caf32';

final class LikedAlbumsFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<Album>>, UserId> {
  const LikedAlbumsFamily._()
    : super(
        retry: null,
        name: r'likedAlbumsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  LikedAlbumsProvider call(UserId userId) =>
      LikedAlbumsProvider._(argument: userId, from: this);

  @override
  String toString() => r'likedAlbumsProvider';
}
