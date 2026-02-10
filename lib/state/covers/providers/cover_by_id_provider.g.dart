// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cover_by_id_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(coverById)
const coverByIdProvider = CoverByIdFamily._();

final class CoverByIdProvider
    extends $FunctionalProvider<AsyncValue<Cover>, Cover, Stream<Cover>>
    with $FutureModifier<Cover>, $StreamProvider<Cover> {
  const CoverByIdProvider._({
    required CoverByIdFamily super.from,
    required CoverId super.argument,
  }) : super(
         retry: null,
         name: r'coverByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$coverByIdHash();

  @override
  String toString() {
    return r'coverByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<Cover> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<Cover> create(Ref ref) {
    final argument = this.argument as CoverId;
    return coverById(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CoverByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$coverByIdHash() => r'74eae235f49e3623d10dd47d2e046a0a12971b5e';

final class CoverByIdFamily extends $Family
    with $FunctionalFamilyOverride<Stream<Cover>, CoverId> {
  const CoverByIdFamily._()
    : super(
        retry: null,
        name: r'coverByIdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CoverByIdProvider call(CoverId coverId) =>
      CoverByIdProvider._(argument: coverId, from: this);

  @override
  String toString() => r'coverByIdProvider';
}
