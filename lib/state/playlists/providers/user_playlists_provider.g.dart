// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_playlists_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(userPlaylists)
const userPlaylistsProvider = UserPlaylistsFamily._();

final class UserPlaylistsProvider
    extends
        $FunctionalProvider<
          AsyncValue<Iterable<Playlist>>,
          Iterable<Playlist>,
          Stream<Iterable<Playlist>>
        >
    with
        $FutureModifier<Iterable<Playlist>>,
        $StreamProvider<Iterable<Playlist>> {
  const UserPlaylistsProvider._({
    required UserPlaylistsFamily super.from,
    required UserId super.argument,
  }) : super(
         retry: null,
         name: r'userPlaylistsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$userPlaylistsHash();

  @override
  String toString() {
    return r'userPlaylistsProvider'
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
    final argument = this.argument as UserId;
    return userPlaylists(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is UserPlaylistsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$userPlaylistsHash() => r'274b95412c553633308d9bf8be7910b5d8f86c62';

final class UserPlaylistsFamily extends $Family
    with $FunctionalFamilyOverride<Stream<Iterable<Playlist>>, UserId> {
  const UserPlaylistsFamily._()
    : super(
        retry: null,
        name: r'userPlaylistsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  UserPlaylistsProvider call(UserId userId) =>
      UserPlaylistsProvider._(argument: userId, from: this);

  @override
  String toString() => r'userPlaylistsProvider';
}
