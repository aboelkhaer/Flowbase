import 'package:flowbase/exports.dart';

part 'change_password_request_body.freezed.dart';
part 'change_password_request_body.g.dart';

@freezed
abstract class ChangePasswordRequestBody with _$ChangePasswordRequestBody {
  const factory ChangePasswordRequestBody({
    required String currentPassword,
    required String newPassword,
    required String newPasswordConfirmation,
  }) = _ChangePasswordRequestBody;

  const ChangePasswordRequestBody._();

  factory ChangePasswordRequestBody.fromJson(Map<String, dynamic> json) =>
      _$ChangePasswordRequestBodyFromJson(json);

  @override
  String toString() => 'ChangePasswordRequestBody(***)';
}
