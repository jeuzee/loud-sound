// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'owner_name_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ownerName)
const ownerNameProvider = OwnerNameFamily._();

final class OwnerNameProvider
    extends $FunctionalProvider<AsyncValue<String>, String, Stream<String>>
    with $FutureModifier<String>, $StreamProvider<String> {
  const OwnerNameProvider._({
    required OwnerNameFamily super.from,
    required UserId super.argument,
  }) : super(
         retry: null,
         name: r'ownerNameProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$ownerNameHash();

  @override
  String toString() {
    return r'ownerNameProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<String> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<String> create(Ref ref) {
    final argument = this.argument as UserId;
    return ownerName(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is OwnerNameProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$ownerNameHash() => r'7a8a72ca16a22f7d391e3b93dbb198a2e02de998';

final class OwnerNameFamily extends $Family
    with $FunctionalFamilyOverride<Stream<String>, UserId> {
  const OwnerNameFamily._()
    : super(
        retry: null,
        name: r'ownerNameProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  OwnerNameProvider call(UserId userId) =>
      OwnerNameProvider._(argument: userId, from: this);

  @override
  String toString() => r'ownerNameProvider';
}
