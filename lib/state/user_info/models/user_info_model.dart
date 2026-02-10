import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:loud_sound/state/constants/firebase_field_name.dart';
import 'package:loud_sound/typedef/user_id.dart';

part 'user_info_model.freezed.dart';
part 'user_info_model.g.dart';

@Freezed(toJson: true, fromJson: true)
abstract class UserInfoModel with _$UserInfoModel {
  const factory UserInfoModel({
    @JsonKey(name: FirebaseFieldName.userId) required UserId userId,
    @JsonKey(name: FirebaseFieldName.displayName) required String displayName,
    String? email,
  }) = _UserInfoModel;

  const UserInfoModel._();

  factory UserInfoModel.fromJson(Map<String, dynamic> json) =>
      _$UserInfoModelFromJson(json);

}
