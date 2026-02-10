import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:loud_sound/services/authentication/authenticator.dart';
import 'package:loud_sound/services/push_notification/providers/push_notification_service_provider.dart';
import 'package:loud_sound/state/auth/backend/authenticator_provider.dart';
import 'package:loud_sound/state/auth/models/auth_result.dart';
import 'package:loud_sound/state/auth/models/auth_state.dart';
import 'package:loud_sound/state/user_info/backend/user_info_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'authentication_provider.g.dart';

@riverpod
class Authentication extends _$Authentication {
  late final Authenticator _authenticator;
  final _userInfoStorage = const UserInfoStorage();

  @override
  AuthState build() {
    _authenticator = ref.read(authenticatorProvider);

    if (_authenticator.isAlreadyLoggedIn) {
      return AuthState(
        result: AuthResult.success,
        isLoading: false,
        userId: _authenticator.userId,
      );
    }
    return AuthState.unknown();
  }

  Future<void> loginWithGoogleAccount() async {
    state = state.copyWith(isLoading: true);
    await _authenticator.signInWithGoogle();
    final AuthResult authResult;
    final userId = _authenticator.userId;

    final pushNotificationService = ref.read(pushNotificationServiceProvider);
    String? token = await pushNotificationService.getFcmToken();
    final notificationSettings = await pushNotificationService.getNotificationSettings();

    if (userId != null) {
      authResult = AuthResult.success;
      await saveUserInfo(
        userId: userId,
        name: _authenticator.user!.displayName,
        email: _authenticator.user!.email,
      );
      if (token != null && notificationSettings.authorizationStatus != AuthorizationStatus.denied) {
        // If user logs in from the different account, we need to update the fcm token
        await saveUserInfo(userId: userId, fcmToken: token);
      }
    } else {
      authResult = AuthResult.failure;
    }

    state = AuthState(result: authResult, isLoading: false, userId: userId);
  }

  Future<void> logOut() async {
    await _authenticator.signOut();
    state = AuthState.unknown();
  }

  Future<void> saveUserInfo({
    required String userId,
    String? email,
    String? name,
    String? fcmToken,
  }) {
    return _userInfoStorage.saveOrUpdateUserInfo(
      userId: userId,
      displayName: name,
      email: email,
      fcmToken: fcmToken,
    );
  }
}
