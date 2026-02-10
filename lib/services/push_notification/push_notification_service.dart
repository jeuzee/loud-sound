import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:loud_sound/services/authentication/authenticator.dart';
import 'package:loud_sound/state/user_info/backend/user_info_storage.dart';

class PushNotificationService {
  PushNotificationService(
    this._authenticator,
    this._userInfoStorage, {
    FirebaseMessaging? messaging,
  }) : _firebaseMessaging = messaging ?? FirebaseMessaging.instance;

  final FirebaseMessaging _firebaseMessaging;
  final Authenticator _authenticator;
  final UserInfoStorage _userInfoStorage;

  Future<String?> getFcmToken() async => await _firebaseMessaging.getToken();

  Future<void> initialize() async {
    final userId = _authenticator.userId;

    try {
      final settings = await _firebaseMessaging.requestPermission();
      if (settings.authorizationStatus == AuthorizationStatus.denied) {
        debugPrint('User denied push notifications permissions.');
        return;
      }

      final token = await getFcmToken();
      debugPrint('fcmToken: $token');
      if (token != null && userId != null) {
        await _userInfoStorage.saveOrUpdateUserInfo(
          userId: userId,
          fcmToken: token,
        );

        _firebaseMessaging.onTokenRefresh.listen((newToken) async {
          await _userInfoStorage.saveOrUpdateUserInfo(
            userId: userId,
            fcmToken: newToken,
          );
        });

        // Handle here all the business logic related to push notifications
        final initialMessage = await _firebaseMessaging.getInitialMessage();

        if (initialMessage != null) {
          _handleMessage(initialMessage, 'App opened from TERMINATED state');
        }

        FirebaseMessaging.onMessage.listen((message) {
          _handleMessage(message, 'Notification received in FOREGROUND');
        });

        FirebaseMessaging.onMessageOpenedApp.listen((message) {
          _handleMessage(message, 'App opened from BACKGROUND');
        });
      }
    } catch (e) {
      debugPrint("Something went wrong initializing push notifications: $e");
      return;
    }
  }

  // Just for logging purposes
  void _handleMessage(RemoteMessage message, String context) {
    debugPrint('[$context]');
    debugPrint('Title: ${message.notification?.title}');
    debugPrint('Body: ${message.notification?.body}');
    debugPrint('Data: ${message.data}');

    final messageType = message.data['type'];

    if (messageType == 'new_like') {
      final trackId = message.data['trackId'];

      if (trackId != null) {
        debugPrint('Track that was liked: $trackId');
      }
    } else if (messageType == 'new_album') {
      final albumId = message.data['albumId'];

      if (albumId != null) {
        debugPrint('Album that was posted: $albumId');
      }
    } else if (messageType == 'new_track') {
      final trackId = message.data['trackId'];

      if (trackId != null) {
        debugPrint('Track that was posted: $trackId');
      }
    }
  }

  Future<NotificationSettings> getNotificationSettings() async {
    return await _firebaseMessaging.getNotificationSettings();
  }
}
