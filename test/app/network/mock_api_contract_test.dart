import 'package:flowbase/app/network/interceptors/mock_api_interceptor.dart';
import 'package:flowbase/app/network/mock/mock_backend.dart';
import 'package:flowbase/exports.dart';
import 'package:flutter_test/flutter_test.dart';

/// Every [ApiServices] call against the mock backend, through the generated
/// Retrofit client and the real models.
void main() {
  late MockBackend backend;

  setUp(() => backend = MockBackend());

  ApiServices apiAs(String email) {
    final dio = Dio(BaseOptions(baseUrl: ApiEndPoint.baseUrl))
      ..interceptors.addAll([
        InterceptorsWrapper(
          onRequest: (options, handler) {
            options.headers['Authorization'] = 'Bearer mock|$email|1';
            handler.next(options);
          },
        ),
        MockApiInterceptor(backend: backend, latency: Duration.zero),
      ]);
    return ApiServices(dio);
  }

  Future<Failure> failureOf(Future<Object?> call) async {
    try {
      await call;
    } on Object catch (error) {
      return ErrorHandler.handle(error).failure;
    }
    fail('Expected the call to fail');
  }

  test('sign in returns a mock token and the persona', () async {
    final response = await ApiServices(
      Dio(BaseOptions(baseUrl: ApiEndPoint.baseUrl))
        ..interceptors.add(
          MockApiInterceptor(backend: backend, latency: Duration.zero),
        ),
    ).signIn(
      const SignInRequestBody(
        email: 'sara.manager@enterprise.test',
        password: 'secret123',
        fcmToken: 'fcm',
      ),
    );

    expect(response.token, startsWith('mock|sara.manager@enterprise.test|'));
    expect(response.user?.access.roleKind, RoleKind.manager);
    expect(response.user?.access.hasFeature(AppFeature.fitexpert), isTrue);
  });

  test('account, home and profile', () async {
    final api = apiAs('sara.manager@enterprise.test');

    expect((await api.getPermission()).data?.roleKind, 'manager');
    final home = (await api.getHome()).data!;
    expect(home.personal?.user?.name, isNotNull);
    expect(home.personal?.attendance, isNotNull);
    expect(home.personal?.leave, isNotNull);
    expect(home.personal?.payroll, isNotNull);
    expect(home.personal?.notifications?.unreadCount, isNotNull);

    final profile = await api.getUserProfile();
    expect(profile.wallet, isNotNull);
    expect(profile.teamPerformance, isNotNull);

    await api.updateProfile(FormData.fromMap({'name': 'Sara A.'}));
    expect(
      (await api.getPersonalInformation()).personalData?.name,
      'Sara A.',
    );

    expect(
      (await api.changePassword(
        const ChangePasswordRequestBody(
          currentPassword: 'secret123',
          newPassword: 'secret456',
          newPasswordConfirmation: 'secret456',
        ),
      )).message,
      isNotNull,
    );
    expect(
      (await failureOf(
        api.changePassword(
          const ChangePasswordRequestBody(
            currentPassword: 'wrong',
            newPassword: 'secret456',
            newPasswordConfirmation: 'secret456',
          ),
        ),
      )).code,
      401,
    );
  });

  test('notifications page, read and delete', () async {
    final api = apiAs('ahmed@pro.test');

    final first = await api.getNotifications(1);
    expect(first.today, isNotEmpty);
    expect(first.recent?.hasMore, isTrue);
    expect((await api.getNotifications(3)).recent?.hasMore, isFalse);

    await api.readNotifications();
    expect((await api.getNotifications(1)).unreadNotifications, 0);

    await api.deleteNotification(first.today.first.id!);
    expect(
      (await api.getNotifications(1)).today.map((item) => item.id),
      isNot(contains(first.today.first.id)),
    );

    await api.deleteUserNotifications(15);
    final cleared = await api.getNotifications(1);
    expect(cleared.today, isEmpty);
    expect(cleared.recent?.data, isEmpty);
  });

  test('a full attendance day', () async {
    final api = apiAs('ahmed@pro.test');

    final before = await api.getCompanyData();
    expect(before.companyLatitude, 30.0444);
    expect(before.hasClockedIn, isFalse);

    expect(
      (await failureOf(
        api.attend(
          const AttendRequestBody(latitude: 31, longitude: 31, type: 'in'),
        ),
      )).code,
      403,
    );

    const atOffice = AttendRequestBody(
      latitude: 30.0444,
      longitude: 31.2357,
      type: 'in',
      askedNote: 'Traffic',
    );
    // Include asked_note so late clock-ins (after 09:15) still succeed.
    await api.attend(atOffice);
    expect((await api.getCompanyData()).isOnShift, isTrue);

    await api.toggleBreak(const PunchTypeRequestBody(type: 'in'));
    expect((await api.getCompanyData()).isOnBreak, isTrue);
    await api.toggleBreak(const PunchTypeRequestBody(type: 'out'));

    await api.attend(atOffice.copyWith(type: 'out'));
    final afterShift = await api.getCompanyData();
    expect(afterShift.hasClockedOut, isTrue);
    expect(afterShift.canStartOvertime, isTrue);

    await api.toggleOvertime(const PunchTypeRequestBody(type: 'in'));
    final overtime = await api.toggleOvertime(
      const PunchTypeRequestBody(type: 'out'),
    );
    expect(overtime.overtimeBonus, isNotNull);

    final history = await api.getAttendance();
    expect(history.records.length, greaterThan(1));
    await api.reportAttendanceProblem(
      history.records.last.id!,
      const AttendDisagreeRequestBody(disagreeNote: 'I was on a client visit'),
    );
    expect(
      (await api.getAttendance()).records.last.reportProblems,
      isNotNull,
    );
  });

  test('leave policy, a permission request and manager approval', () async {
    final api = apiAs('sara.manager@enterprise.test');
    final year = DateTime.now().year;
    final request = VacationRequestBody(
      startDate: AppFormatters.apiDate(DateTime.now()),
      type: 'Permission',
      note: 'Bank',
      fromTime: '09:00',
      toTime: '10:00',
    );

    expect((await api.getVacations()).needsPolicyAcknowledgement, isTrue);
    expect((await failureOf(api.sendVacationRequest(request))).code, 422);

    await api.acknowledgeVacationPolicy();
    final usedBefore = (await api.getVacationBalance(year)).permission?.used;
    await api.sendVacationRequest(request);
    final balance = await api.getVacationBalance(year);
    expect(balance.annualTotal, isNotNull);
    expect(balance.permission?.used, isNot(usedBefore));

    final mine = (await api.getVacations()).data;
    await api.deleteVacation(mine.first.id!);
    expect(
      (await api.getVacations()).data.map((item) => item.id),
      isNot(contains(mine.first.id)),
    );

    final team = await api.getAllRequests();
    expect(team.pending, isNotEmpty);
    await api.updateVacationStatus(
      team.pending.first.id!,
      VacationStatusRequestBody(status: RequestStatus.accepted.apiValue),
    );
    expect(
      (await api.getAllRequests()).pending.length,
      team.pending.length - 1,
    );
  });

  test('wallet, complaints, tasks and FitExpert', () async {
    final api = apiAs('sara.manager@enterprise.test');

    expect((await api.getUserWallet()).wallet?.availableBalance, isNotNull);
    expect((await api.getWalletDays()).days, isNotEmpty);

    await api.sendComplaint(
      ComplaintRequestBody(
        type: ComplaintType.meetManager.apiValue,
        userNote: 'Can we talk about my schedule?',
      ),
    );
    expect(
      (await api.getComplaints()).data.first.complaintType,
      ComplaintType.meetManager,
    );
    final team = await api.getAllComplaints();
    await api.updateComplaint(
      team.pending.first.id!,
      ComplaintUpdateRequestBody(
        status: RequestStatus.accepted.apiValue,
        adminNote: 'Tomorrow at 11',
        adminTime: AppFormatters.apiDateTime(DateTime(2026, 11, 7, 11)),
      ),
    );

    final tasks = await api.getTasks(null);
    expect(tasks.data, isNotEmpty);
    expect(
      (await api.getTasks(TaskStatus.done.apiValue)).data.map(
        (task) => task.taskStatus,
      ),
      everyElement(TaskStatus.done),
    );
    final task = tasks.data.first;
    await api.updateTaskStatus(
      task.id!,
      TaskStatusRequestBody(status: TaskStatus.done.apiValue),
    );
    expect(
      (await api.getTask(task.id!)).data?.taskStatus,
      TaskStatus.done,
    );

    expect((await api.syncProgramsPerCompany()).recordsInserted, 42);
    expect((await api.syncProgramsPerCompany()).recordsInserted, 3);
  });

  test('tenant, role and session errors match the guide', () async {
    final hrAgent = apiAs('ahmed@hr-co.test');

    final tenant = await failureOf(hrAgent.getTasks(null));
    expect(tenant.isFeatureNotEnabled, isTrue);
    expect((await failureOf(hrAgent.getAllRequests())).code, 403);
    expect(
      (await failureOf(apiAs('expired@pro.test').getHome())).code,
      401,
    );
    expect(
      (await failureOf(apiAs('suspended@pro.test').getHome())).message,
      ApiMessages.accountDeactivated,
    );
  });
}
