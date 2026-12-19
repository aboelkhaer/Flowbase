import 'package:flowbase/exports.dart';

/// Who a module is built for.
enum ModuleAudience { everyone, management }

/// One button in the home menu.
///
/// Visible when the tenant has [feature] and the employee passes the checks:
/// - [ModuleAudience.everyone]: needs [permission] when set (admins bypass).
/// - [ModuleAudience.management]: needs a non-agent role kind, or [permission]
///   when set.
/// - [ability]: a `can` flag that must be true, whatever the audience.
class AppModule {
  const AppModule({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.route,
    required this.feature,
    this.audience = ModuleAudience.everyone,
    this.permission,
    this.ability,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final String route;
  final AppFeature feature;
  final ModuleAudience audience;
  final String? permission;
  final String? ability;

  bool isVisibleTo(UserAccess access) {
    if (!access.hasFeature(feature)) return false;
    final ability = this.ability;
    if (ability != null && !access.can(ability)) return false;
    final permission = this.permission;
    final hasPermission =
        permission != null && access.hasPermission(permission);
    return switch (audience) {
      ModuleAudience.everyone =>
        permission == null ||
            hasPermission ||
            access.roleKind == RoleKind.admin,
      ModuleAudience.management => access.isManagement || hasPermission,
    };
  }
}

/// Every screen reachable from the home menu. Only modules with working
/// mobile endpoints belong here, so a subscribed feature never opens an
/// empty screen.
abstract final class AppModules {
  static const List<AppModule> all = [
    AppModule(
      title: AppStrings.punchInOut,
      subtitle: AppStrings.punchInOutSubtitle,
      icon: Icons.fingerprint_rounded,
      route: AppRoutes.punch,
      feature: AppFeature.attendance,
      permission: AppPermissions.readAttendances,
    ),
    AppModule(
      title: AppStrings.myAttendance,
      subtitle: AppStrings.myAttendanceSubtitle,
      icon: Icons.event_available_outlined,
      route: AppRoutes.attendanceHistory,
      feature: AppFeature.attendance,
      permission: AppPermissions.readAttendances,
    ),
    AppModule(
      title: AppStrings.leaveAndPermissions,
      subtitle: AppStrings.leaveAndPermissionsSubtitle,
      icon: Icons.beach_access_outlined,
      route: AppRoutes.vacations,
      feature: AppFeature.attendance,
      permission: AppPermissions.readVacations,
    ),
    AppModule(
      title: AppStrings.leaveApprovals,
      subtitle: AppStrings.leaveApprovalsSubtitle,
      icon: Icons.fact_check_outlined,
      route: AppRoutes.vacationApprovals,
      feature: AppFeature.attendance,
      audience: ModuleAudience.management,
    ),
    AppModule(
      title: AppStrings.wallet,
      subtitle: AppStrings.walletSubtitle,
      icon: Icons.account_balance_wallet_outlined,
      route: AppRoutes.wallet,
      feature: AppFeature.salaries,
    ),
    AppModule(
      title: AppStrings.complaints,
      subtitle: AppStrings.complaintsSubtitle,
      icon: Icons.support_agent_outlined,
      route: AppRoutes.complaints,
      feature: AppFeature.complaints,
      permission: AppPermissions.readComplaints,
    ),
    AppModule(
      title: AppStrings.complaintsReview,
      subtitle: AppStrings.complaintsReviewSubtitle,
      icon: Icons.rate_review_outlined,
      route: AppRoutes.complaintsReview,
      feature: AppFeature.complaints,
      audience: ModuleAudience.management,
    ),
    AppModule(
      title: AppStrings.tasks,
      subtitle: AppStrings.tasksSubtitle,
      icon: Icons.task_alt_rounded,
      route: AppRoutes.tasks,
      feature: AppFeature.tasks,
      ability: AppAbilities.readTasks,
    ),
    AppModule(
      title: AppStrings.fitExpertSync,
      subtitle: AppStrings.fitExpertSyncSubtitle,
      icon: Icons.sync_rounded,
      route: AppRoutes.fitExpertSync,
      feature: AppFeature.fitexpert,
    ),
  ];

  /// Visible modules grouped by section, in [AppSection] order. Sections
  /// without a visible module are left out.
  static List<(AppSection, List<AppModule>)> visibleSections(
    UserAccess access,
  ) {
    final visible = all.where((module) => module.isVisibleTo(access)).toList();
    return [
      for (final section in AppSection.values)
        if (visible.where((module) => module.feature.section == section).toList()
            case final modules when modules.isNotEmpty)
          (section, modules),
    ];
  }
}
