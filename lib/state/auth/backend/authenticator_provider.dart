import 'package:loud_sound/services/authentication/authenticator.dart';
import 'package:loud_sound/services/authentication/providers/firebase_auth_service_provider.dart';
import 'package:loud_sound/services/authentication/providers/google_auth_service_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';


part 'authenticator_provider.g.dart';

@riverpod
Authenticator authenticator(Ref ref) {
  final googleService = ref.read(googleAuthenticationServiceProvider);
  final firebaseService = ref.read(firebaseAuthenticationServiceProvider);

  return Authenticator(googleService, firebaseService);
}
