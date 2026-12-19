import 'package:flowbase/exports.dart';

part 'permission_model_response.freezed.dart';
part 'permission_model_response.g.dart';

/// `/permission`: the same user payload as login, wrapped in `data`.
@freezed
abstract class PermissionModelResponse with _$PermissionModelResponse {
  const factory PermissionModelResponse({UserModel? data}) =
      _PermissionModelResponse;

  factory PermissionModelResponse.fromJson(Map<String, dynamic> json) =>
      _$PermissionModelResponseFromJson(json);
}
