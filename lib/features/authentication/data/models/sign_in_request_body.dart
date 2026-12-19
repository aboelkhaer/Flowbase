import 'package:flowbase/exports.dart';

part 'sign_in_request_body.freezed.dart';
part 'sign_in_request_body.g.dart';

@freezed
abstract class SignInRequestBody with _$SignInRequestBody {
  const factory SignInRequestBody({
    required String email,
    required String password,
    required String fcmToken,
  }) = _SignInRequestBody;

  const SignInRequestBody._();

  factory SignInRequestBody.fromJson(Map<String, dynamic> json) =>
      _$SignInRequestBodyFromJson(json);

  @override
  String toString() => 'SignInRequestBody(email: $email, password: ***)';
}
