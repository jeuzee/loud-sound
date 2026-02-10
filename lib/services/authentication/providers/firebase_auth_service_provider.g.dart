// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'firebase_auth_service_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(firebaseAuthenticationService)
const firebaseAuthenticationServiceProvider =
    FirebaseAuthenticationServiceProvider._();

final class FirebaseAuthenticationServiceProvider
    extends
        $FunctionalProvider<
          FirebaseAuthenticationService,
          FirebaseAuthenticationService,
          FirebaseAuthenticationService
        >
    with $Provider<FirebaseAuthenticationService> {
  const FirebaseAuthenticationServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'firebaseAuthenticationServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$firebaseAuthenticationServiceHash();

  @$internal
  @override
  $ProviderElement<FirebaseAuthenticationService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  FirebaseAuthenticationService create(Ref ref) {
    return firebaseAuthenticationService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FirebaseAuthenticationService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FirebaseAuthenticationService>(
        value,
      ),
    );
  }
}

String _$firebaseAuthenticationServiceHash() =>
    r'3d8aa61cf30b53347d8802db2540b7f5b3db0299';
