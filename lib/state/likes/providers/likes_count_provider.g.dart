// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'likes_count_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(likesCount)
const likesCountProvider = LikesCountFamily._();

final class LikesCountProvider
    extends $FunctionalProvider<AsyncValue<int>, int, Stream<int>>
    with $FutureModifier<int>, $StreamProvider<int> {
  const LikesCountProvider._({
    required LikesCountFamily super.from,
    required (String, String) super.argument,
  }) : super(
         retry: null,
         name: r'likesCountProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$likesCountHash();

  @override
  String toString() {
    return r'likesCountProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $StreamProviderElement<int> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<int> create(Ref ref) {
    final argument = this.argument as (String, String);
    return likesCount(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is LikesCountProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$likesCountHash() => r'70ded4b70eafdaddc68470298e653d5456c74f1d';

final class LikesCountFamily extends $Family
    with $FunctionalFamilyOverride<Stream<int>, (String, String)> {
  const LikesCountFamily._()
    : super(
        retry: null,
        name: r'likesCountProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  LikesCountProvider call(String whereFieldName, String itemId) =>
      LikesCountProvider._(argument: (whereFieldName, itemId), from: this);

  @override
  String toString() => r'likesCountProvider';
}
