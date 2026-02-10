// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'has_liked_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(hasLiked)
const hasLikedProvider = HasLikedFamily._();

final class HasLikedProvider
    extends $FunctionalProvider<AsyncValue<bool>, bool, Stream<bool>>
    with $FutureModifier<bool>, $StreamProvider<bool> {
  const HasLikedProvider._({
    required HasLikedFamily super.from,
    required (String, String) super.argument,
  }) : super(
         retry: null,
         name: r'hasLikedProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$hasLikedHash();

  @override
  String toString() {
    return r'hasLikedProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $StreamProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<bool> create(Ref ref) {
    final argument = this.argument as (String, String);
    return hasLiked(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is HasLikedProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$hasLikedHash() => r'c15a584430ddf6c6e32a402db2f54c6c791cebe7';

final class HasLikedFamily extends $Family
    with $FunctionalFamilyOverride<Stream<bool>, (String, String)> {
  const HasLikedFamily._()
    : super(
        retry: null,
        name: r'hasLikedProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  HasLikedProvider call(String whereFieldName, String itemId) =>
      HasLikedProvider._(argument: (whereFieldName, itemId), from: this);

  @override
  String toString() => r'hasLikedProvider';
}
