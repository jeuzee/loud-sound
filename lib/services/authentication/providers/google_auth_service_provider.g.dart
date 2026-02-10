// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'google_auth_service_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(googleAuthenticationService)
const googleAuthenticationServiceProvider =
    GoogleAuthenticationServiceProvider._();

final class GoogleAuthenticationServiceProvider
    extends
        $FunctionalProvider<
          GoogleAuthenticationService,
          GoogleAuthenticationService,
          GoogleAuthenticationService
        >
    with $Provider<GoogleAuthenticationService> {
  const GoogleAuthenticationServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'googleAuthenticationServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$googleAuthenticationServiceHash();

  @$internal
  @override
  $ProviderElement<GoogleAuthenticationService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GoogleAuthenticationService create(Ref ref) {
    return googleAuthenticationService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GoogleAuthenticationService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GoogleAuthenticationService>(value),
    );
  }
}

String _$googleAuthenticationServiceHash() =>
    r'dfab73f1a0c59d49bc4662cba8a469e2073496e8';
