import 'package:flowbase/exports.dart';

/// Staff mobile API under `/api/mobile/...` (see `docs/mobile-api-handoff.md`).
/// Paths are relative to [baseUrl]; `{id}` segments are filled by Retrofit
/// `@Path` parameters.
abstract final class ApiEndPoint {
  /// Override per environment with --dart-define=API_BASE_URL=https://...
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://main-manager.test/api',
  );

  /// When true, `MockApiInterceptor` answers every endpoint below with
  /// documented sample data, so the app runs without the backend. On by
  /// default outside release builds; disable with
  /// --dart-define=USE_MOCK_API=false.
  static const bool useMockApi = bool.fromEnvironment(
    'USE_MOCK_API',
    defaultValue: !kReleaseMode,
  );

  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 60);
  static const Duration receiveTimeout = Duration(seconds: 30);

  // Account
  static const String login = '/mobile/login';
  static const String logout = '/mobile/logout';
  static const String changePassword = '/mobile/password';
  static const String permission = '/mobile/permissions';

  // Home / session
  static const String homeProfile = '/mobile/home';

  // Profile and notifications
  static const String userProfile = '/mobile/profile';
  static const String personalInformation = '/mobile/profile/personal';
  static const String updateProfile = '/mobile/profile';
  static const String notifications = '/mobile/notifications';
  static const String readNotifications = '/mobile/notifications/read';
  static const String deleteNotification = '/mobile/notifications/{id}';
  static const String deleteUserNotifications =
      '/mobile/notifications/user/{userId}';

  // HR: attendance (feature `attendance`)
  static const String companyData = '/mobile/attendance/today';
  static const String attend = '/mobile/attendance/punch';
  static const String breakTime = '/mobile/attendance/break';
  static const String overtime = '/mobile/attendance/overtime';
  static const String attendance = '/mobile/attendance';
  static const String attendDisagree = '/mobile/attendance/{id}/disagree';

  // HR: leave (feature `attendance`)
  static const String vacations = '/mobile/leaves';
  static const String acknowledgeVacationPolicy =
      '/mobile/leaves/policy/acknowledge';
  static const String vacationBalance = '/mobile/leaves/balance';
  static const String vacationRequest = '/mobile/leaves';
  static const String deleteVacation = '/mobile/leaves/{id}';
  static const String allRequests = '/mobile/team/inbox';
  /// Transitional until approvals use `POST /mobile/team/inbox/approve`.
  static const String updateVacation = '/mobile/leaves/{id}/status';

  // HR: salaries (feature `salaries`)
  static const String wallet = '/mobile/payroll/days';
  static const String userWallet = '/mobile/payroll/payslip';

  // HR: complaints (feature `complaints`) — not in handoff yet; keep under mobile.
  static const String complaintRequest = '/mobile/complaints';
  static const String complaints = '/mobile/complaints/mine';
  static const String allComplaints = '/mobile/complaints/all';
  static const String updateComplaint = '/mobile/complaints/{id}';

  // Operations: tasks (feature `tasks`)
  static const String tasks = '/mobile/tasks';
  static const String task = '/mobile/tasks/{id}';
  static const String taskStatus = '/mobile/tasks/{id}/status';

  // Integrations: FitExpert (feature `fitexpert`)
  static const String syncProgramsPerCompany = '/mobile/fitexpert/sync';
}

