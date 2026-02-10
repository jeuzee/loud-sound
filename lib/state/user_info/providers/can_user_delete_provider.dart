import 'package:loud_sound/state/auth/providers/user_id_provider.dart';
import 'package:loud_sound/typedef/user_id.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'can_user_delete_provider.g.dart';

@riverpod
Stream<bool> canUserDelete(Ref ref, UserId userId,) {
  final loggedInUserId = ref.watch(userIdProvider);
  return Stream.value(userId == loggedInUserId);
}