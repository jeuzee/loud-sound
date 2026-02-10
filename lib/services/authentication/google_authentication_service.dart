import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_sign_in/google_sign_in.dart';

class GoogleAuthenticationService {
  GoogleAuthenticationService({GoogleSignIn? googleSignIn})
    : _googleSignIn = googleSignIn ?? GoogleSignIn.instance;

  final GoogleSignIn _googleSignIn;
  bool isInitialize = false;

  Future<({String accessToken, String idToken})> signIn() async {
    if (!isInitialize) {
      await _googleSignIn.initialize(
        serverClientId: dotenv.env['SERVER_CLIENT'],
      );
      isInitialize = true;
    }

    final GoogleSignInAccount googleUser = await _googleSignIn.authenticate();
    final authorizationClient = googleUser.authorizationClient;
    GoogleSignInClientAuthorization? authorization = await authorizationClient
        .authorizationForScopes(['email', 'profile']);

    final idToken = googleUser.authentication.idToken;
    final accessToken = authorization?.accessToken;

    if (accessToken == null || idToken == null) {
      throw GoogleSignInException(
        code: GoogleSignInExceptionCode.unknownError,
        description:
            "Authorization failed: idToken: $idToken or accessToken: $accessToken is null",
      );
    }

    return (accessToken: accessToken, idToken: idToken);
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
  }
}
