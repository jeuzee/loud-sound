// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'can_user_delete_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(canUserDelete)
const canUserDeleteProvider = CanUserDeleteFamily._();

final class CanUserDeleteProvider
    extends $FunctionalProvider<AsyncValue<bool>, bool, Stream<bool>>
    with $FutureModifier<bool>, $StreamProvider<bool> {
  const CanUserDeleteProvider._({
    required CanUserDeleteFamily super.from,
    required UserId super.argument,
  }) : super(
         retry: null,
         name: r'canUserDeleteProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$canUserDeleteHash();

  @override
  String toString() {
    return r'canUserDeleteProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<bool> create(Ref ref) {
    final argument = this.argument as UserId;
    return canUserDelete(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CanUserDeleteProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$canUserDeleteHash() => r'f3f47c7d4783a142c77faf66190feac309734c2c';

final class CanUserDeleteFamily extends $Family
    with $FunctionalFamilyOverride<Stream<bool>, UserId> {
  const CanUserDeleteFamily._()
    : super(
        retry: null,
        name: r'canUserDeleteProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CanUserDeleteProvider call(UserId userId) =>
      CanUserDeleteProvider._(argument: userId, from: this);

  @override
  String toString() => r'canUserDeleteProvider';
}
