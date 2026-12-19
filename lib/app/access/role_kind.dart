/// The `role_kind` the backend assigns to every employee.
enum RoleKind {
  agent,
  manager,
  admin;

  /// Unknown or missing values fall back to [agent], the least privileged.
  static RoleKind fromKey(String? key) => switch (key?.trim().toLowerCase()) {
    'manager' => manager,
    'admin' => admin,
    _ => agent,
  };

  bool get isManagement => this != agent;
}
