import 'package:firebase_auth/firebase_auth.dart';
import 'package:loud_sound/services/authentication/firebase_authentication_service.dart';
import 'package:loud_sound/services/authentication/google_authentication_service.dart';
import 'package:loud_sound/state/auth/models/auth_result.dart';
import 'package:loud_sound/typedef/user_id.dart';

class Authenticator {
  final GoogleAuthenticationService _googleAuthentication;
  final FirebaseAuthenticationService _firebaseAuthenticationService;

  Authenticator(
    this._googleAuthentication,
    this._firebaseAuthenticationService,
  );

  bool get isAlreadyLoggedIn =>
      _firebaseAuthenticationService.getCurrentUser() != null;

  UserId? get userId => _firebaseAuthenticationService.getCurrentUser()?.uid;

  User? get user => _firebaseAuthenticationService.getCurrentUser();

  Future<AuthResult> signInWithGoogle() async {
    final tokens = await _googleAuthentication.signIn();

    final result = await _firebaseAuthenticationService.signInWithGoogle(
      accessToken: tokens.accessToken,
      idToken: tokens.idToken,
    );

    return result;
  }

  Future<void> signOut() async {
    await _googleAuthentication.signOut();
    await _firebaseAuthenticationService.signOut();
  }
}
