// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'authenticator_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(authenticator)
const authenticatorProvider = AuthenticatorProvider._();

final class AuthenticatorProvider
    extends $FunctionalProvider<Authenticator, Authenticator, Authenticator>
    with $Provider<Authenticator> {
  const AuthenticatorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authenticatorProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authenticatorHash();

  @$internal
  @override
  $ProviderElement<Authenticator> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Authenticator create(Ref ref) {
    return authenticator(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Authenticator value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Authenticator>(value),
    );
  }
}

String _$authenticatorHash() => r'b68548f6a6a6bcab6c0f25ceb0347dfa0f2d6feb';
