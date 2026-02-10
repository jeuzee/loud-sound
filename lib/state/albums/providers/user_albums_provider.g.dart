// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_albums_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(userAlbums)
const userAlbumsProvider = UserAlbumsFamily._();

final class UserAlbumsProvider
    extends
        $FunctionalProvider<
          AsyncValue<Iterable<Album>>,
          Iterable<Album>,
          Stream<Iterable<Album>>
        >
    with $FutureModifier<Iterable<Album>>, $StreamProvider<Iterable<Album>> {
  const UserAlbumsProvider._({
    required UserAlbumsFamily super.from,
    required (UserId, {bool withLikes}) super.argument,
  }) : super(
         retry: null,
         name: r'userAlbumsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$userAlbumsHash();

  @override
  String toString() {
    return r'userAlbumsProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $StreamProviderElement<Iterable<Album>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<Iterable<Album>> create(Ref ref) {
    final argument = this.argument as (UserId, {bool withLikes});
    return userAlbums(ref, argument.$1, withLikes: argument.withLikes);
  }

  @override
  bool operator ==(Object other) {
    return other is UserAlbumsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$userAlbumsHash() => r'4a7911e1db2f56538238a8adee202b03d71e94a8';

final class UserAlbumsFamily extends $Family
    with
        $FunctionalFamilyOverride<
          Stream<Iterable<Album>>,
          (UserId, {bool withLikes})
        > {
  const UserAlbumsFamily._()
    : super(
        retry: null,
        name: r'userAlbumsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  UserAlbumsProvider call(UserId userId, {bool withLikes = true}) =>
      UserAlbumsProvider._(
        argument: (userId, withLikes: withLikes),
        from: this,
      );

  @override
  String toString() => r'userAlbumsProvider';
}
