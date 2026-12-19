import 'package:flowbase/exports.dart';

/// What the signed-in employee may see, built only from server data:
/// tenant features, Spatie permissions, role kind and `can` abilities.
class UserAccess {
  UserAccess({
    Iterable<String> features = const [],
    Iterable<String> permissions = const [],
    this.roleKind = RoleKind.agent,
    Map<String, bool> abilities = const {},
  }) : features = {for (final key in features) ?AppFeature.fromKey(key)},
       permissions = permissions.toSet(),
       abilities = Map.unmodifiable(abilities);

  static final UserAccess none = UserAccess();

  final Set<AppFeature> features;
  final Set<String> permissions;
  final RoleKind roleKind;
  final Map<String, bool> abilities;

  bool hasFeature(AppFeature feature) => features.contains(feature);

  bool hasPermission(String permission) => permissions.contains(permission);

  bool can(String ability) => abilities[ability] ?? false;

  bool get isManagement => roleKind.isManagement;
}
