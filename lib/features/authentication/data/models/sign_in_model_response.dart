import 'package:flowbase/exports.dart';

part 'sign_in_model_response.freezed.dart';
part 'sign_in_model_response.g.dart';

@freezed
abstract class SignInModelResponse with _$SignInModelResponse {
  const factory SignInModelResponse({String? token, UserModel? user}) =
      _SignInModelResponse;

  factory SignInModelResponse.fromJson(Map<String, dynamic> json) =>
      _$SignInModelResponseFromJson(json);
}
