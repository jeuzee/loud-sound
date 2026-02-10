// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_tracks_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(userTracks)
const userTracksProvider = UserTracksFamily._();

final class UserTracksProvider
    extends
        $FunctionalProvider<
          AsyncValue<Iterable<Track>>,
          Iterable<Track>,
          Stream<Iterable<Track>>
        >
    with $FutureModifier<Iterable<Track>>, $StreamProvider<Iterable<Track>> {
  const UserTracksProvider._({
    required UserTracksFamily super.from,
    required (UserId, {bool withLikes}) super.argument,
  }) : super(
         retry: null,
         name: r'userTracksProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$userTracksHash();

  @override
  String toString() {
    return r'userTracksProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $StreamProviderElement<Iterable<Track>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<Iterable<Track>> create(Ref ref) {
    final argument = this.argument as (UserId, {bool withLikes});
    return userTracks(ref, argument.$1, withLikes: argument.withLikes);
  }

  @override
  bool operator ==(Object other) {
    return other is UserTracksProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$userTracksHash() => r'5d74c2024190896bef5d0c326264eeec580b3ad1';

final class UserTracksFamily extends $Family
    with
        $FunctionalFamilyOverride<
          Stream<Iterable<Track>>,
          (UserId, {bool withLikes})
        > {
  const UserTracksFamily._()
    : super(
        retry: null,
        name: r'userTracksProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  UserTracksProvider call(UserId userId, {bool withLikes = true}) =>
      UserTracksProvider._(
        argument: (userId, withLikes: withLikes),
        from: this,
      );

  @override
  String toString() => r'userTracksProvider';
}
