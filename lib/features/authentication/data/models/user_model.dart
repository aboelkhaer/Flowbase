import 'package:flowbase/exports.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

/// The employee returned by `/login` (`user`) and `/permission` (`data`).
@freezed
abstract class UserModel with _$UserModel {
  const factory UserModel({
    @AsInt() int? id,
    @Default('') String name,
    @Default('') String email,
    @AsString() String? phone,
    @AsInt() int? sectionId,
    String? sectionName,
    SectionRefModel? section,

    /// The SaaS tenant, not a client company inside the system.
    TenantCompanyModel? company,
    ManagerModel? manager,
    @JsonKey(fromJson: stringListFromJson) @Default(<String>[]) List<String> roles,
    String? roleKind,
    @JsonKey(fromJson: stringListFromJson)
    @Default(<String>[])
    List<String> permissions,
    @JsonKey(fromJson: stringListFromJson)
    @Default(<String>[])
    List<String> features,
    @JsonKey(fromJson: abilitiesFromJson)
    @Default(<String, bool>{})
    Map<String, bool> can,
    String? updatedAt,
  }) = _UserModel;

  const UserModel._();

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  UserAccess get access => UserAccess(
    features: features,
    permissions: permissions,
    roleKind: RoleKind.fromKey(roleKind),
    abilities: can,
  );

  String? get primaryRole => roles.isEmpty ? null : roles.first;

  String? get displaySection => section?.name ?? sectionName;
}

@freezed
abstract class SectionRefModel with _$SectionRefModel {
  const factory SectionRefModel({@AsInt() int? id, String? name}) =
      _SectionRefModel;

  factory SectionRefModel.fromJson(Map<String, dynamic> json) =>
      _$SectionRefModelFromJson(json);
}

@freezed
abstract class TenantCompanyModel with _$TenantCompanyModel {
  const factory TenantCompanyModel({
    @AsInt() int? id,
    String? name,
    String? slug,
  }) = _TenantCompanyModel;

  factory TenantCompanyModel.fromJson(Map<String, dynamic> json) =>
      _$TenantCompanyModelFromJson(json);
}

@freezed
abstract class ManagerModel with _$ManagerModel {
  const factory ManagerModel({
    @AsInt() int? id,
    String? name,
    String? email,
    @AsString() String? phone,
  }) = _ManagerModel;

  factory ManagerModel.fromJson(Map<String, dynamic> json) =>
      _$ManagerModelFromJson(json);
}
