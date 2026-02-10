import 'package:loud_sound/services/push_notification/push_notification_service.dart';
import 'package:loud_sound/state/auth/backend/authenticator_provider.dart';
import 'package:loud_sound/state/user_info/backend/user_info_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';


part 'push_notification_service_provider.g.dart';

@riverpod
PushNotificationService pushNotificationService(Ref ref) {
  final auth = ref.read(authenticatorProvider);
  return PushNotificationService(
    auth,
    const UserInfoStorage(),
  );
}
