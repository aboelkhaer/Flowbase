import 'package:flowbase/exports.dart';
import 'package:flutter_test/flutter_test.dart';

/// Responses saved in the backend's Postman collection ("SST Mobile API"),
/// for a tenant subscribed to HR only.
const Map<String, dynamic> _hrUser = {
  'id': 15,
  'name': 'Ahmed',
  'email': 'ahmed@hr-co.test',
  'phone': '01000000000',
  'section_id': 3,
  'section_name': 'Sales',
  'section': {'id': 3, 'name': 'Sales'},
  'company': {'id': 2, 'name': 'HR Co', 'slug': 'hr-co'},
  'manager': {
    'id': 8,
    'name': 'Sara',
    'email': 'sara@hr-co.test',
    'phone': '01011111111',
  },
  'roles': ['Agent'],
  'role_kind': 'agent',
  'permissions': ['read_attendances', 'read_vacations', 'read_complaints'],
  'features': ['users', 'attendance', 'salaries', 'complaints'],
  'can': {
    'read_tasks': false,
    'create_tasks': false,
    'update_tasks': false,
    'delete_tasks': false,
  },
  'updated_at': '2026-10-28T00:00:00+03:00',
};

const Map<String, dynamic> _hrHome = {
  'data': {
    'features': ['users', 'attendance', 'salaries', 'complaints'],
    'personal': {
      'user': {
        'id': 15,
        'name': 'Ahmed',
        'job_title': 'Agent',
        'section': {'id': 3, 'name': 'Sales'},
      },
      'attendance': {
        'work_date': '2026-12-07',
        'status': 'absent',
        'shift': {
          'name': 'Morning',
          'starts_at': '09:00',
          'ends_at': '17:00',
        },
        'checked_in_at': null,
        'checked_out_at': null,
        'late_minutes': 0,
        'early_minutes': 0,
      },
      'leave': {
        'balances': {'regular': 8, 'sick': 5, 'emergency': 6},
        'permission_hours_remaining': 8,
        'pending_count': 1,
      },
      'payroll': {
        'month': '2026-12',
        'net_salary': 8000,
        'has_salary': true,
        'snapshot_missing': false,
      },
      'sales_targets': null,
      'notifications': {'unread_count': 0, 'latest': <Object>[]},
    },
    'management': null,
  },
};

const Map<String, dynamic> _hrUserProfile = {
  'personal_data': {
    'name': 'Ahmed',
    'section_name': 'Sales',
    'site': 'office',
    'email': 'ahmed@hr-co.test',
    'birthday_date': null,
    'join_date': '2026-01-01',
    'address': null,
    'phone': '01000000000',
    'gender': null,
    'status': null,
    'profile_image': null,
  },
  'wallet': {
    'salary': '8000.00',
    'net_salary': '8000.00',
    'bonus': '0.00',
    'deduction': '0.00',
  },
  'attendance': {'total_delay': '0 hr: 00m', 'total_attend_time': '0 hr: 00m'},
  'vacations': {
    'vacation_count': '0',
    'permission_count': '0',
    'pending_count': '0',
  },
  'errors': null,
  'percentage': {
    'final_percentage': '70.00',
    'final_grade': 'B',
    'manger_evaluation': null,
    'errors': null,
    'attend': '80.00',
    'productivity': null,
  },
  'team_performance': null,
};

const Map<String, dynamic> _permissionRequest = {
  'id': 41,
  'section': 'Sales',
  'role': 'Agent',
  'user_name': 'Ahmed',
  'start_date': '2026-10-28',
  'end_date': '2026-10-28',
  'days_count': 1,
  'hours': 3,
  'from_time': '09:00',
  'to_time': '11:30',
  'requests': '09:00 - 11:30',
  'note': 'Doctor',
  'status': 'Pending',
  'type': 'Permission',
  'created_at': '2026-10-28T01:00:00.000000Z',
};

const Map<String, dynamic> _vacations = {
  'has_read': true,
  'must_acknowledge': false,
  'message': null,
  'instructions': {'version': '1', 'title': 'رصيدك السنوي', 'content': '...'},
  'types': [
    {
      'value': 'Permission',
      'label': 'Requests',
      'form': 'requests',
      'fields': ['from_time', 'to_time'],
      'deducts_balance': false,
      'unit': 'hours',
      'monthly_hours_limit': 8,
      'monthly_limit': 8,
    },
  ],
  'balance': <String, dynamic>{},
  'data': [_permissionRequest],
};

void main() {
  test('login: token, user and the access it grants', () {
    final response = SignInModelResponse.fromJson({
      'token': '1|plainTextToken',
      'user': _hrUser,
    });
    final access = response.user!.access;

    expect(response.token, '1|plainTextToken');
    expect(response.user!.company?.name, 'HR Co');
    expect(access.hasFeature(AppFeature.salaries), isTrue);
    expect(access.hasFeature(AppFeature.tasks), isFalse);
    expect(access.can(AppAbilities.readTasks), isFalse);
    expect(access.isManagement, isFalse);
  });

  test('/permission wraps the same user in data', () {
    final response = PermissionModelResponse.fromJson({'data': _hrUser});

    expect(response.data?.features, _hrUser['features']);
  });

  test('/mobile/home parses the personal employee feed', () {
    final data = HomeModelResponse.fromJson(_hrHome).data!;

    expect(data.unreadNotifications, 0);
    expect(data.personal?.user?.name, 'Ahmed');
    expect(data.personal?.attendance?.status, 'absent');
    expect(data.personal?.leave?.balances?.regular, 8);
    expect(data.personal?.payroll?.netSalary, '8000');
    expect(data.personal?.salesTargets, isNull);
    expect(data.features, ['users', 'attendance', 'salaries', 'complaints']);
  });

  test('payroll and leave stay null when the API omits them', () {
    final parsed = HomeModelResponse.fromJson(_hrHome).data!;
    final data = parsed.copyWith(
      personal: parsed.personal?.copyWith(payroll: null, leave: null),
    );

    expect(data.personal?.payroll, isNull);
    expect(data.personal?.leave, isNull);
    expect(data.personal?.user, isNotNull);
  });

  test('/user-profile keeps unsubscribed blocks null', () {
    final profile = UserProfileModelResponse.fromJson(_hrUserProfile);

    expect(profile.wallet?.salary, '8000.00');
    expect(profile.attendance?.totalDelay, '0 hr: 00m');
    expect(profile.errors, isNull);
    expect(profile.teamPerformance, isNull);
    expect(profile.percentage?.mangerEvaluation, isNull);
  });

  test('/vacations: policy flags, the hourly Requests type and a request', () {
    final response = VacationsModelResponse.fromJson(_vacations);
    final permission = response.requestTypes.single;
    final request = response.data.single;

    expect(response.needsPolicyAcknowledgement, isFalse);
    expect(permission.isHourly, isTrue);
    expect(permission.deductsBalance, isFalse);
    expect(permission.monthlyHoursLimit, '8');
    expect(request.isPermission, isTrue);
    expect(request.requests, '09:00 - 11:30');
    expect(request.requestStatus, RequestStatus.pending);
  });

  test('without types, the form falls back to the documented ones', () {
    final response = VacationsModelResponse.fromJson({
      'must_acknowledge': true,
      'data': <Object>[],
    });

    expect(response.needsPolicyAcknowledgement, isTrue);
    expect(
      response.requestTypes.map((type) => type.value),
      ['Permission', 'Home', 'Emergency', 'Sick', 'Regular'],
    );
  });

  test('statuses map from the backend spelling', () {
    expect(RequestStatus.fromApi('Not Accept'), RequestStatus.rejected);
    expect(RequestStatus.fromApi('Accepted'), RequestStatus.accepted);
    expect(RequestStatus.fromApi(null), RequestStatus.pending);
    expect(RequestStatus.accepted.apiValue, 'Accepted');
    expect(RequestStatus.rejected.apiValue, 'Not Accept');
  });

  group('VacationRequestParams.validate', () {
    final permission = VacationTypeModel.documented.first;
    final sick = VacationTypeModel.documented.firstWhere(
      (type) => type.value == 'Sick',
    );
    final day = DateTime(2026, 10, 28);

    test('a permission needs a time range that ends after it starts', () {
      VacationRequestParams params({TimeOfDay? from, TimeOfDay? to}) =>
          VacationRequestParams(
            type: permission,
            startDate: day,
            note: 'Doctor',
            fromTime: from,
            toTime: to,
          );

      expect(params().validate(), AppStrings.timeRequired);
      expect(
        params(
          from: const TimeOfDay(hour: 11, minute: 30),
          to: const TimeOfDay(hour: 9, minute: 0),
        ).validate(),
        AppStrings.toTimeBeforeFrom,
      );
      final valid = params(
        from: const TimeOfDay(hour: 9, minute: 0),
        to: const TimeOfDay(hour: 11, minute: 30),
      );
      expect(valid.validate(), isNull);
      expect(valid.toBody().toJson(), {
        'start_date': '2026-10-28',
        'type': 'Permission',
        'note': 'Doctor',
        'from_time': '09:00',
        'to_time': '11:30',
      });
    });

    test('leave days need an end date on or after the start', () {
      expect(
        VacationRequestParams(
          type: sick,
          startDate: day,
          endDate: day.subtract(const Duration(days: 1)),
          note: 'Medical report',
        ).validate(),
        AppStrings.endDateBeforeStart,
      );
      expect(
        VacationRequestParams(
          type: sick,
          startDate: day,
          endDate: day,
          note: 'Medical report',
        ).validate(),
        isNull,
      );
    });

    test('the note is required and at most 255 characters', () {
      VacationRequestParams params(String note) =>
          VacationRequestParams(type: sick, startDate: day, note: note);

      expect(params('   ').validate(), AppStrings.noteRequired);
      expect(params('a' * 256).validate(), AppStrings.textTooLong(255));
      expect(params('a' * 255).validate(), isNull);
    });
  });
}
