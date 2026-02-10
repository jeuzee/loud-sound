import 'package:loud_sound/services/authentication/google_authentication_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'google_auth_service_provider.g.dart';

@riverpod
GoogleAuthenticationService googleAuthenticationService(Ref ref) {
  return GoogleAuthenticationService();
}
