import 'package:flowbase/exports.dart';
import 'package:flutter_test/flutter_test.dart';

const _hrPlan = ['users', 'attendance', 'salaries', 'complaints'];
const _agentPermissions = [
  AppPermissions.readAttendances,
  AppPermissions.readVacations,
  AppPermissions.readComplaints,
];

List<String> _visibleTitles(UserAccess access) => [
  for (final module in AppModules.all)
    if (module.isVisibleTo(access)) module.title,
];

void main() {
  test('an HR-only agent sees the employee HR modules only', () {
    final access = UserAccess(
      features: _hrPlan,
      permissions: _agentPermissions,
    );

    expect(_visibleTitles(access), [
      AppStrings.punchInOut,
      AppStrings.myAttendance,
      AppStrings.leaveAndPermissions,
      AppStrings.wallet,
      AppStrings.complaints,
    ]);
  });

  test('managers also get the review modules of subscribed features', () {
    final access = UserAccess(
      features: _hrPlan,
      permissions: _agentPermissions,
      roleKind: RoleKind.manager,
    );

    expect(
      _visibleTitles(access),
      containsAll([AppStrings.leaveApprovals, AppStrings.complaintsReview]),
    );
  });

  test('a missing permission hides a module unless the role is admin', () {
    final agent = UserAccess(features: _hrPlan);
    final admin = UserAccess(features: _hrPlan, roleKind: RoleKind.admin);

    expect(_visibleTitles(agent), [AppStrings.wallet]);
    expect(_visibleTitles(admin), contains(AppStrings.punchInOut));
  });

  test('tasks need the feature and the read_tasks ability', () {
    final withoutAbility = UserAccess(features: ['users', 'tasks']);
    final withAbility = UserAccess(
      features: ['users', 'tasks'],
      abilities: {AppAbilities.readTasks: true},
    );
    final withoutFeature = UserAccess(
      features: _hrPlan,
      abilities: {AppAbilities.readTasks: true},
    );

    expect(_visibleTitles(withoutAbility), isNot(contains(AppStrings.tasks)));
    expect(_visibleTitles(withAbility), [AppStrings.tasks]);
    expect(_visibleTitles(withoutFeature), isNot(contains(AppStrings.tasks)));
  });

  test('unknown keys and modules without a mobile API add nothing', () {
    final access = UserAccess(
      features: ['users', 'transactions', 'some_future_module'],
      roleKind: RoleKind.admin,
    );

    expect(access.features, {AppFeature.users, AppFeature.transactions});
    expect(_visibleTitles(access), isEmpty);
    expect(AppModules.visibleSections(access), isEmpty);
  });

  test('sections keep their order and leave out empty ones', () {
    final access = UserAccess(
      features: ['users', 'attendance', 'tasks', 'fitexpert'],
      permissions: _agentPermissions,
      abilities: {AppAbilities.readTasks: true},
    );

    expect(
      [for (final (section, _) in AppModules.visibleSections(access)) section],
      [AppSection.hr, AppSection.operations, AppSection.integrations],
    );
  });

  test('the user model builds access from the login payload', () {
    final user = UserModel.fromJson({
      'id': 15,
      'name': 'Ahmed',
      'roles': ['Agent'],
      'role_kind': 'manager',
      'permissions': ['read_attendances'],
      'features': ['users', 'attendance'],
      'can': {'read_tasks': true, 'update_tasks': false},
    });

    expect(user.access.roleKind, RoleKind.manager);
    expect(user.access.hasFeature(AppFeature.attendance), isTrue);
    expect(user.access.hasPermission(AppPermissions.readAttendances), isTrue);
    expect(user.access.can(AppAbilities.readTasks), isTrue);
    expect(user.access.can(AppAbilities.updateTasks), isFalse);
  });
}
