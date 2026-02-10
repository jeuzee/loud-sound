import 'package:loud_sound/services/authentication/firebase_authentication_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'firebase_auth_service_provider.g.dart';

@riverpod
FirebaseAuthenticationService firebaseAuthenticationService(Ref ref) {
  return FirebaseAuthenticationService();
}
