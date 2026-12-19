/// Spatie permission names the app checks in `permissions`.
abstract final class AppPermissions {
  static const String readAttendances = 'read_attendances';
  static const String readVacations = 'read_vacations';
  static const String readComplaints = 'read_complaints';
}

/// Keys of the `can` abilities object.
abstract final class AppAbilities {
  static const String readTasks = 'read_tasks';
  static const String createTasks = 'create_tasks';
  static const String updateTasks = 'update_tasks';
  static const String deleteTasks = 'delete_tasks';
}
