import 'dart:math' as math;

import 'package:flowbase/app/network/interceptors/auth_interceptor.dart';
import 'package:flowbase/exports.dart';

/// A reply from [MockBackend].
class MockReply {
  const MockReply(this.body, {this.statusCode = 200});

  MockReply.message(String message, {int statusCode = 200})
    : this({'message': message}, statusCode: statusCode);

  final Object? body;
  final int statusCode;
}

/// In-memory stand-in for the main-manager mobile API, shaped after the
/// backend guide and the Postman samples. State lasts for one app run.
///
/// The persona comes from the sign-in email, which the token carries, so a
/// restart keeps the session:
/// - Plan: a domain label `hr` gets HR only (users, attendance, salaries,
///   complaints), `enterprise` gets every feature, anything else gets Pro
///   (everything except fitexpert).
/// - Role kind: `admin` or `manager` in the local part; otherwise agent.
/// - Sign-in errors: local part `unknown` gets 401 "This email is incorrect",
///   `deactivated` gets 403 "Your account is deactivated", and the password
///   `wrong` gets 401 "Wrong Password".
/// - Mid-session errors: `expired` in the local part gets 401 on every call
///   after sign-in, `suspended` gets the deactivated 403, and `downgraded`
///   signs in with Pro features while the server enforces HR, so feature
///   calls return the tenant 403.
///
/// Punches must come from within 200 m of the company at 30.0444, 31.2357.
/// On the iOS simulator: `xcrun simctl location <device> set 30.0444,31.2357`.
class MockBackend {
  MockBackend() {
    _seed();
  }

  static const double _companyLatitude = 30.0444;
  static const double _companyLongitude = 31.2357;
  static const double _allowedSpace = 200;
  static const int _monthlyPermissionHours = 8;
  static const int _annualLeaveDays = 21;
  static const int _notificationsPerPage = 10;

  static final DateFormat _ymdFormat = DateFormat('yyyy-MM-dd');
  static final DateFormat _timeFormat = DateFormat('hh:mm:ss a');

  late final List<_Route> _routes = [
    // Account
    _Route('POST', ApiEndPoint.login, _login, authenticated: false),
    _Route(
      'POST',
      ApiEndPoint.logout,
      (_) => MockReply.message('Logged out successfully'),
    ),
    _Route(
      'GET',
      ApiEndPoint.permission,
      (request) => MockReply({'data': _userJson(request.user)}),
    ),
    _Route('PUT', ApiEndPoint.changePassword, _changePassword),

    // Home
    _Route('GET', ApiEndPoint.homeProfile, _home),

    // Profile and notifications
    _Route('GET', ApiEndPoint.userProfile, _userProfile),
    _Route('GET', ApiEndPoint.personalInformation, _personalInformation),
    _Route('POST', ApiEndPoint.updateProfile, _updateProfile),
    _Route('GET', ApiEndPoint.notifications, _notificationsPage),
    _Route('POST', ApiEndPoint.readNotifications, _readNotifications),
    _Route('DELETE', ApiEndPoint.deleteNotification, _deleteNotification),
    _Route(
      'DELETE',
      ApiEndPoint.deleteUserNotifications,
      _deleteUserNotifications,
    ),

    // Attendance
    _Route('GET', ApiEndPoint.companyData, _companyData, feature: 'attendance'),
    _Route('POST', ApiEndPoint.attend, _attend, feature: 'attendance'),
    _Route('POST', ApiEndPoint.breakTime, _break, feature: 'attendance'),
    _Route('POST', ApiEndPoint.overtime, _overtime, feature: 'attendance'),
    _Route('GET', ApiEndPoint.attendance, _attendance, feature: 'attendance'),
    _Route(
      'POST',
      ApiEndPoint.attendDisagree,
      _attendDisagree,
      feature: 'attendance',
    ),

    // Leave and permissions
    _Route('GET', ApiEndPoint.vacations, _vacations, feature: 'attendance'),
    _Route(
      'POST',
      ApiEndPoint.acknowledgeVacationPolicy,
      _acknowledgePolicy,
      feature: 'attendance',
    ),
    _Route(
      'GET',
      ApiEndPoint.vacationBalance,
      _vacationBalance,
      feature: 'attendance',
    ),
    _Route(
      'POST',
      ApiEndPoint.vacationRequest,
      _vacationRequest,
      feature: 'attendance',
    ),
    _Route(
      'DELETE',
      ApiEndPoint.deleteVacation,
      _deleteVacation,
      feature: 'attendance',
    ),
    _Route(
      'GET',
      ApiEndPoint.allRequests,
      _allRequests,
      feature: 'attendance',
      managementOnly: true,
    ),
    _Route(
      'PUT',
      ApiEndPoint.updateVacation,
      _updateVacation,
      feature: 'attendance',
      managementOnly: true,
    ),

    // Wallet
    _Route('GET', ApiEndPoint.userWallet, _userWallet, feature: 'salaries'),
    _Route('GET', ApiEndPoint.wallet, _walletDays, feature: 'salaries'),

    // Complaints
    _Route(
      'POST',
      ApiEndPoint.complaintRequest,
      _complaintRequest,
      feature: 'complaints',
    ),
    _Route(
      'GET',
      ApiEndPoint.complaints,
      (_) => MockReply({'data': _myComplaints}),
      feature: 'complaints',
    ),
    _Route(
      'GET',
      ApiEndPoint.allComplaints,
      _allComplaints,
      feature: 'complaints',
      managementOnly: true,
    ),
    _Route(
      'PUT',
      ApiEndPoint.updateComplaint,
      _updateComplaint,
      feature: 'complaints',
      managementOnly: true,
    ),

    // Tasks
    _Route('GET', ApiEndPoint.tasks, _tasksList, feature: 'tasks'),
    _Route('GET', ApiEndPoint.task, _taskDetails, feature: 'tasks'),
    _Route('POST', ApiEndPoint.taskStatus, _updateTaskStatus, feature: 'tasks'),

    // FitExpert
    _Route(
      'POST',
      ApiEndPoint.syncProgramsPerCompany,
      _syncPrograms,
      feature: 'fitexpert',
    ),
  ];

  // Today's punches.
  DateTime? _attendAt;
  DateTime? _leaveAt;
  DateTime? _breakInAt;
  DateTime? _breakOutAt;
  DateTime? _overtimeInAt;
  DateTime? _overtimeOutAt;
  int _breakRound = 0;
  int _overtimeRound = 0;
  int _delayMinutesToday = 0;
  String? _delayNote;
  String? _todayProblem;

  bool _policyAcknowledged = false;
  int _nextId = 500;
  int _syncRuns = 0;

  final Map<String, String?> _profile = {
    'name': null,
    'phone': '01000000000',
    'address': '12 Tahrir St, Cairo',
    'birthday': '1996-04-12',
    'join_date': '2026-01-01',
    'gender': 'male',
    'status': 'single',
    'education': 'Bachelor of Commerce',
    'university': 'Cairo University',
    'profile_image': null,
    'front_id_image': null,
    'back_id_image': null,
  };

  final List<Map<String, dynamic>> _attendanceRecords = [];
  final List<Map<String, dynamic>> _notifications = [];
  final List<Map<String, dynamic>> _myVacations = [];
  final List<Map<String, dynamic>> _teamVacations = [];
  final List<Map<String, dynamic>> _myComplaints = [];
  final List<Map<String, dynamic>> _teamComplaints = [];
  final List<Map<String, dynamic>> _tasks = [];

  /// Answers [options], or a 404 for paths the mock doesn't know.
  MockReply handle(RequestOptions options) {
    for (final route in _routes) {
      final params = route.match(options.method, options.path);
      if (params == null) continue;
      _Persona? persona;
      if (route.authenticated) {
        persona = _Persona.fromAuthorization(
          options.headers[AuthInterceptor.headerName],
        );
        if (persona == null || persona.localPart.contains('expired')) {
          return MockReply.message('Unauthenticated.', statusCode: 401);
        }
        if (persona.localPart.contains('suspended')) {
          return MockReply.message(
            ApiMessages.accountDeactivated,
            statusCode: 403,
          );
        }
        if (route.feature case final feature? when !persona.has(feature)) {
          return MockReply.message(
            ApiMessages.featureNotEnabled,
            statusCode: 403,
          );
        }
        if (route.managementOnly && !persona.isManagement) {
          return MockReply.message(
            'User does not have the right roles.',
            statusCode: 403,
          );
        }
      }
      return route.handler(_MockRequest(options, params, persona));
    }
    return MockReply.message(
      'No mock for ${options.method} ${options.path}.',
      statusCode: 404,
    );
  }

  // Account

  MockReply _login(_MockRequest request) {
    final email = request.string('email')?.toLowerCase() ?? '';
    if (!email.contains('@')) {
      return _invalid('email', 'The email field must be a valid email.');
    }
    if (request.string('password') == null) {
      return _invalid('password', 'The password field is required.');
    }
    if (request.string('fcm_token') == null) {
      return _invalid('fcm_token', 'The fcm token field is required.');
    }
    final persona = _Persona(email);
    if (persona.localPart == 'unknown') {
      return MockReply.message('This email is incorrect', statusCode: 401);
    }
    if (request.string('password') == 'wrong') {
      return MockReply.message('Wrong Password', statusCode: 401);
    }
    if (persona.localPart == 'deactivated') {
      return MockReply.message(ApiMessages.accountDeactivated, statusCode: 403);
    }
    return MockReply({
      'token': 'mock|$email|${DateTime.now().millisecondsSinceEpoch}',
      'user': _userJson(persona, features: persona.signInFeatures),
    });
  }

  MockReply _changePassword(_MockRequest request) {
    if (request.string('current_password') == 'wrong') {
      return MockReply.message('Wrong Password', statusCode: 401);
    }
    if ((request.string('new_password') ?? '').length < 6) {
      return _invalid(
        'new_password',
        'The new password field must be at least 6 characters.',
      );
    }
    return MockReply.message('Password changed successfully');
  }

  Map<String, dynamic> _userJson(_Persona persona, {List<String>? features}) {
    final hasTasks = persona.has('tasks');
    return {
      'id': persona.id,
      'name': _profile['name'] ?? persona.name,
      'email': persona.email,
      'phone': _profile['phone'],
      'section_id': 3,
      'section_name': 'Sales',
      'section': {'id': 3, 'name': 'Sales'},
      'company': {
        'id': 2,
        'name': persona.companyName,
        'slug': persona.companyName.toLowerCase().replaceAll(' ', '-'),
      },
      'manager': persona.isManagement
          ? null
          : {
              'id': 8,
              'name': 'Sara Adel',
              'email': 'sara@${persona.domain}',
              'phone': '01011111111',
            },
      'roles': [persona.roleTitle],
      'role_kind': persona.roleKind,
      'permissions': const [
        'read_attendances',
        'read_vacations',
        'read_complaints',
      ],
      'features': features ?? persona.features,
      'can': {
        'read_tasks': hasTasks,
        'create_tasks': hasTasks && persona.isManagement,
        'update_tasks': hasTasks && persona.isManagement,
        'delete_tasks': hasTasks && persona.roleKind == 'admin',
      },
      'updated_at': '2026-10-28T00:00:00+03:00',
    };
  }

  // Home

  MockReply _home(_MockRequest request) {
    final user = request.user;
    bool has(String feature) => user.has(feature);
    final unread = _visibleNotifications(
      user,
    ).where((item) => item['read'] != true).length;
    return MockReply({
      'data': {
        'features': user.features,
        'personal': {
          'user': {
            'id': user.id,
            'name': user.name,
            'job_title': user.roleTitle,
            'section': {'id': 3, 'name': 'Sales'},
          },
          'attendance': has('attendance')
              ? {
                  'work_date': _ymd(_today),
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
                }
              : null,
          'leave': has('attendance')
              ? {
                  'balances': {
                    'regular': 8,
                    'sick': 5,
                    'emergency': 6,
                  },
                  'permission_hours_remaining': 8,
                  'pending_count': 1,
                }
              : null,
          'tasks': null,
          'payroll': has('salaries')
              ? {
                  'month':
                      '${_today.year}-${_today.month.toString().padLeft(2, '0')}',
                  'net_salary': 8000,
                  'has_salary': true,
                  'snapshot_missing': false,
                }
              : null,
          'sales_targets': has('sales_targets') || has('reports')
              ? {
                  'assigned': 1,
                  'current': 1,
                  'not_linked': 0,
                  'met': 0,
                }
              : null,
          'performance': null,
          'notifications': {
            'unread_count': unread,
            'latest': <Map<String, dynamic>>[],
          },
          'evaluation': null,
        },
        'management': user.isManagement ? <String, dynamic>{} : null,
      },
    });
  }

  // Profile

  MockReply _userProfile(_MockRequest request) {
    final user = request.user;
    bool has(String feature) => user.has(feature);
    final pending = _myVacations
        .where((item) => item['status'] == 'Pending')
        .length;
    return MockReply({
      'personal_data': {
        'name': _profile['name'] ?? user.name,
        'section_name': 'Sales',
        'site': 'office',
        'email': user.email,
        'birthday_date': _profile['birthday'],
        'join_date': _profile['join_date'],
        'address': _profile['address'],
        'phone': _profile['phone'],
        'gender': _profile['gender'],
        'status': _profile['status'],
        'profile_image': _profile['profile_image'],
      },
      'wallet': has('salaries')
          ? {
              'salary': '8000.00',
              'net_salary': '8250.00',
              'bonus': '500.00',
              'deduction': '250.00',
            }
          : null,
      'attendance': has('attendance')
          ? {'total_delay': '0 hr: 35m', 'total_attend_time': '142 hr: 10m'}
          : null,
      'vacations': has('attendance')
          ? {
              'vacation_count': '3',
              'permission_count': '1',
              'pending_count': '$pending',
            }
          : null,
      'errors': has('errors') ? {'error_count': '2'} : null,
      'percentage': {
        'final_percentage': '70.00',
        'final_grade': 'B',
        'manger_evaluation': '90.00',
        'errors': has('errors') ? '3.00' : null,
        'attend': has('attendance') ? '80.00' : null,
        'productivity': has('programs') || has('messages') ? '76.50' : null,
      },
      'team_performance': has('team_performance')
          ? {
              'my_points': '128',
              'my_section_rank': '3',
              'section_total_ranked': '14',
            }
          : null,
    });
  }

  MockReply _personalInformation(_MockRequest request) {
    final user = request.user;
    return MockReply({
      'data': {
        'personal_data': {
          'name': _profile['name'] ?? user.name,
          'section_name': 'Sales',
          'email': user.email,
          'birthday': _profile['birthday'],
          'join_date': _profile['join_date'],
          'front_id_image': _profile['front_id_image'],
          'back_id_image': _profile['back_id_image'],
          'profile_image': _profile['profile_image'],
          'address': _profile['address'],
          'phone': _profile['phone'],
          'gender': _profile['gender'],
          'status': _profile['status'],
        },
        'education': {
          'education': _profile['education'],
          'university': _profile['university'],
        },
      },
    });
  }

  MockReply _updateProfile(_MockRequest request) {
    const editable = {
      'name',
      'birthday',
      'join_date',
      'address',
      'phone',
      'gender',
      'status',
      'education',
      'university',
    };
    for (final MapEntry(:key, :value) in request.formFields.entries) {
      if (editable.contains(key)) _profile[key] = value;
    }
    final gender = _profile['gender'];
    if (gender != null && !{'male', 'female', 'other'}.contains(gender)) {
      return _invalid('gender', 'The selected gender is invalid.');
    }
    final stamp = DateTime.now().millisecondsSinceEpoch;
    for (final key in request.formFiles) {
      _profile[key] = switch (key) {
        'profile_image' =>
          'https://i.pravatar.cc/400?u=${request.user.email}&v=$stamp',
        _ => 'https://picsum.photos/seed/$key$stamp/640/400',
      };
    }
    return MockReply.message('Profile updated successfully');
  }

  // Notifications

  List<Map<String, dynamic>> _visibleNotifications(_Persona user) {
    bool visible(Map<String, dynamic> item) => switch (item['type']) {
      'task' => user.has('tasks'),
      'vacation' => user.has('attendance'),
      'complain' => user.has('complaints'),
      'issue' => user.has('errors'),
      _ => true,
    };
    return _notifications.where(visible).toList();
  }

  MockReply _notificationsPage(_MockRequest request) {
    final page = math.max(1, int.tryParse(request.query('page') ?? '') ?? 1);
    final visible = _visibleNotifications(request.user);
    bool isToday(Map<String, dynamic> item) =>
        DateUtils.isSameDay(DateTime.parse(item['created_at'] as String).toLocal(), DateTime.now());
    final today = visible.where(isToday).toList();
    final earlier = visible.where((item) => !isToday(item)).toList();
    final lastPage = math.max(1, (earlier.length / _notificationsPerPage).ceil());
    return MockReply({
      'today': page == 1 ? today : const <Object>[],
      'recent': {
        'data': earlier
            .skip((page - 1) * _notificationsPerPage)
            .take(_notificationsPerPage)
            .toList(),
        'current_page': page,
        'last_page': lastPage,
        'next_page_url': page < lastPage
            ? '${ApiEndPoint.baseUrl}${ApiEndPoint.notifications}?page=${page + 1}'
            : null,
        'total': earlier.length,
      },
      'unread_notifications': visible
          .where((item) => item['read'] != true)
          .length,
    });
  }

  MockReply _readNotifications(_MockRequest request) {
    for (final item in _notifications) {
      item['read'] = true;
    }
    return MockReply.message('Notifications marked as read');
  }

  MockReply _deleteNotification(_MockRequest request) {
    final before = _notifications.length;
    _notifications.removeWhere((item) => item['id'] == request.params['id']);
    return before == _notifications.length
        ? MockReply.message('Notification not found.', statusCode: 404)
        : MockReply.message('Notification deleted successfully');
  }

  MockReply _deleteUserNotifications(_MockRequest request) {
    if (request.intParam('userId') != request.user.id) {
      return MockReply.message(
        'You can only delete your own notifications.',
        statusCode: 403,
      );
    }
    _notifications.clear();
    return MockReply.message('Notifications deleted successfully');
  }

  // Attendance

  bool get _isOnShift => _attendAt != null && _leaveAt == null;

  bool get _isOnBreak => _isOnShift && _breakInAt != null && _breakOutAt == null;

  bool get _isOnOvertime => _overtimeInAt != null && _overtimeOutAt == null;

  MockReply _companyData(_MockRequest request) {
    final attendAt = _attendAt;
    return MockReply({
      'data': {
        'company_latitude': '$_companyLatitude',
        'company_longitude': '$_companyLongitude',
        'allowed_space': '${_allowedSpace.round()}',
        'attend_time': _time(attendAt),
        'leave_time': _time(_leaveAt),
        'time_worked': attendAt == null
            ? null
            : _duration((_leaveAt ?? DateTime.now()).difference(attendAt)),
        'since_clock_in': _time(attendAt),
        'break_in': _time(_breakInAt),
        'break_out': _time(_breakOutAt),
        'break_round': '$_breakRound',
        'over_time_in': _time(_overtimeInAt),
        'over_time_out': _time(_overtimeOutAt),
        'over_time_round': '$_overtimeRound',
        'overtime_status': _leaveAt != null,
      },
    });
  }

  MockReply _attend(_MockRequest request) {
    final latitude = double.tryParse('${request.body['latitude']}');
    final longitude = double.tryParse('${request.body['longitude']}');
    if (latitude == null || longitude == null) {
      return _invalid('latitude', 'The latitude field is required.');
    }
    final distance = _distanceMeters(
      latitude,
      longitude,
      _companyLatitude,
      _companyLongitude,
    );
    if (distance > _allowedSpace) {
      return MockReply.message(
        'You are not within the company area',
        statusCode: 403,
      );
    }
    final now = DateTime.now();
    switch (request.string('type')) {
      case 'in':
        if (_attendAt != null) {
          return MockReply.message(
            'You have already clocked in today.',
            statusCode: 422,
          );
        }
        final shiftStart = DateTime(now.year, now.month, now.day, 9);
        final lateBy = now.difference(shiftStart).inMinutes;
        final delayMinutes = lateBy > 15 ? lateBy : 0;
        final note = request.string('asked_note');
        if (delayMinutes > 0 && note == null) {
          return MockReply({
            'message': 'You are $delayMinutes minutes late. Please add a '
                'reason.',
            'requires_delay_reason': true,
            'delay_minutes': delayMinutes,
          }, statusCode: 422);
        }
        _attendAt = now;
        _delayMinutesToday = delayMinutes;
        _delayNote = note;
        return MockReply.message('Clocked in successfully');
      case 'out':
        if (_attendAt == null) {
          return MockReply.message(
            'You have not clocked in today.',
            statusCode: 422,
          );
        }
        if (_leaveAt != null) {
          return MockReply.message(
            'You have already clocked out today.',
            statusCode: 422,
          );
        }
        if (_isOnBreak) _breakOutAt = now;
        _leaveAt = now;
        return MockReply.message('Clocked out successfully');
      default:
        return _invalid('type', 'The selected type is invalid.');
    }
  }

  MockReply _break(_MockRequest request) {
    switch (request.string('type')) {
      case 'in':
        if (!_isOnShift) {
          return MockReply.message(
            'Clock in before taking a break.',
            statusCode: 422,
          );
        }
        if (_isOnBreak) {
          return MockReply.message(
            'You are already on a break.',
            statusCode: 422,
          );
        }
        _breakInAt = DateTime.now();
        _breakOutAt = null;
        _breakRound++;
        return MockReply.message('Break started');
      case 'out':
        if (!_isOnBreak) {
          return MockReply.message('You are not on a break.', statusCode: 422);
        }
        _breakOutAt = DateTime.now();
        return MockReply.message('Break ended');
      default:
        return _invalid('type', 'The selected type is invalid.');
    }
  }

  MockReply _overtime(_MockRequest request) {
    switch (request.string('type')) {
      case 'in':
        if (_leaveAt == null) {
          return MockReply.message(
            'Overtime starts after you clock out.',
            statusCode: 422,
          );
        }
        if (_isOnOvertime) {
          return MockReply.message(
            'Overtime is already running.',
            statusCode: 422,
          );
        }
        _overtimeInAt = DateTime.now();
        _overtimeOutAt = null;
        _overtimeRound++;
        return MockReply.message('Overtime started');
      case 'out':
        final startedAt = _overtimeInAt;
        if (!_isOnOvertime || startedAt == null) {
          return MockReply.message(
            'Overtime is not running.',
            statusCode: 422,
          );
        }
        final now = DateTime.now();
        _overtimeOutAt = now;
        final hours = now.difference(startedAt).inMinutes / 60;
        return MockReply({
          'message': 'Overtime ended',
          'overtime_bonus': (hours * 50).toStringAsFixed(2),
        });
      default:
        return _invalid('type', 'The selected type is invalid.');
    }
  }

  MockReply _attendance(_MockRequest request) {
    final attendAt = _attendAt;
    final leaveAt = _leaveAt;
    return MockReply({
      'percentage': '80.00',
      'attendnce': [
        if (attendAt != null)
          {
            'id': 999,
            'date': _ymd(_today),
            'attend': _time(attendAt),
            'leave': _time(leaveAt),
            'delay': '$_delayMinutesToday',
            'points': _delayMinutesToday > 0 ? '0' : '1',
            'user_name': request.user.name,
            'time_in_SSt': leaveAt == null
                ? null
                : _duration(leaveAt.difference(attendAt)),
            'asked_note': _delayNote,
            'report_problems': _todayProblem,
            'total_overtime_hours': null,
          },
        ..._attendanceRecords,
      ],
    });
  }

  MockReply _attendDisagree(_MockRequest request) {
    final note = request.string('disagree_note');
    if (note == null) {
      return _invalid('disagree_note', 'The disagree note field is required.');
    }
    final id = request.intParam('id');
    if (id == 999 && _attendAt != null) {
      _todayProblem = note;
      return MockReply.message('Submitted successfully');
    }
    final record = _attendanceRecords.where((item) => item['id'] == id);
    if (record.isEmpty) {
      return MockReply.message('Record not found.', statusCode: 404);
    }
    record.first['report_problems'] = note;
    return MockReply.message('Submitted successfully');
  }

  // Leave and permissions

  static const List<Map<String, dynamic>> _leaveTypes = [
    {
      'value': 'Permission',
      'label': 'Requests',
      'form': 'requests',
      'fields': ['from_time', 'to_time'],
      'deducts_balance': false,
      'unit': 'hours',
      'monthly_hours_limit': _monthlyPermissionHours,
      'monthly_limit': _monthlyPermissionHours,
    },
    {'value': 'Home', 'label': 'Work from home', 'deducts_balance': false},
    {'value': 'Emergency', 'label': 'Emergency', 'deducts_balance': true},
    {'value': 'Sick', 'label': 'Sick', 'deducts_balance': true},
    {'value': 'Regular', 'label': 'Regular', 'deducts_balance': true},
  ];

  MockReply _vacations(_MockRequest request) {
    return MockReply({
      'has_read': _policyAcknowledged,
      'must_acknowledge': !_policyAcknowledged,
      'message': null,
      'instructions': {
        'version': '1',
        'title': 'Leave policy',
        'content':
            'Annual balance: 21 days, of which 6 are emergency leave.\n'
            'Hourly permissions: up to 8 hours a month without deduction.\n'
            'Sick leave needs a medical report.\n'
            'Leave requests open after your first 3 months.',
      },
      'types': _leaveTypes,
      'balance': const <String, dynamic>{},
      'data': _myVacations,
    });
  }

  MockReply _acknowledgePolicy(_MockRequest request) {
    _policyAcknowledged = true;
    return MockReply.message('Policy acknowledged');
  }

  int get _permissionHoursUsed => _myVacations
      .where(
        (item) =>
            item['type'] == 'Permission' && item['status'] != 'Not Accept',
      )
      .fold(0, (sum, item) => sum + (item['hours'] as int? ?? 0));

  int _daysUsed(String type) => _myVacations
      .where((item) => item['type'] == type && item['status'] != 'Not Accept')
      .fold(0, (sum, item) => sum + (item['days_count'] as int? ?? 0));

  MockReply _vacationBalance(_MockRequest request) {
    final year = int.tryParse(request.query('year') ?? '') ?? _today.year;
    Map<String, int> bucket(String type, int total) {
      final used = _daysUsed(type);
      return {'total': total, 'used': used, 'remaining': math.max(0, total - used)};
    }

    final annualUsed =
        _daysUsed('Emergency') + _daysUsed('Sick') + _daysUsed('Regular');
    final permissionUsed = _permissionHoursUsed;
    return MockReply({
      'data': {
        'year': year,
        'annual_total': _annualLeaveDays,
        'annual_used': annualUsed,
        'annual_remaining': math.max(0, _annualLeaveDays - annualUsed),
        'emergency': bucket('Emergency', 6),
        'sick': bucket('Sick', 5),
        'regular': bucket('Regular', 10),
        'permission': {
          'used': permissionUsed,
          'remaining': math.max(0, _monthlyPermissionHours - permissionUsed),
          'monthly_limit': _monthlyPermissionHours,
        },
      },
    });
  }

  MockReply _vacationRequest(_MockRequest request) {
    if (!_policyAcknowledged) {
      return MockReply.message(
        'Please read and acknowledge the leave policy first.',
        statusCode: 422,
      );
    }
    final type = request.string('type');
    final note = request.string('note');
    final start = DateTime.tryParse(request.string('start_date') ?? '');
    if (!_leaveTypes.any((item) => item['value'] == type)) {
      return _invalid('type', 'The selected type is invalid.');
    }
    if (start == null) {
      return _invalid('start_date', 'The start date field is required.');
    }
    if (note == null || note.length > 255) {
      return _invalid('note', 'The note field is required (255 max).');
    }
    final user = request.user;
    final item = <String, dynamic>{
      'id': _nextId++,
      'section': 'Sales',
      'role': user.roleTitle,
      'user_name': _profile['name'] ?? user.name,
      'start_date': _ymd(start),
      'note': note,
      'status': 'Pending',
      'type': type,
      'created_at': DateTime.now().toUtc().toIso8601String(),
    };
    if (type == 'Permission') {
      final fromTime = request.string('from_time');
      final toTime = request.string('to_time');
      final from = _minutesOf(fromTime);
      final to = _minutesOf(toTime);
      if (from == null || to == null) {
        return _invalid(
          'from_time',
          'The from time and to time fields are required for permissions.',
        );
      }
      if (to <= from) {
        return _invalid('to_time', 'The to time must be after the from time.');
      }
      final hours = ((to - from) / 60).ceil();
      if (_permissionHoursUsed + hours > _monthlyPermissionHours) {
        return MockReply.message(
          'This exceeds your $_monthlyPermissionHours permission hours for '
          'the month.',
          statusCode: 422,
        );
      }
      item.addAll({
        'end_date': _ymd(start),
        'days_count': 1,
        'hours': hours,
        'from_time': fromTime,
        'to_time': toTime,
        'requests': '$fromTime - $toTime',
      });
    } else {
      final end = DateTime.tryParse(request.string('end_date') ?? '') ?? start;
      if (end.isBefore(start)) {
        return _invalid(
          'end_date',
          'The end date must be a date after or equal to start date.',
        );
      }
      item.addAll({
        'end_date': _ymd(end),
        'days_count': end.difference(start).inDays + 1,
      });
    }
    _myVacations.insert(0, item);
    return MockReply({'message': 'Request submitted successfully', 'data': item});
  }

  MockReply _deleteVacation(_MockRequest request) {
    final id = request.intParam('id');
    final matches = _myVacations.where((item) => item['id'] == id).toList();
    if (matches.isEmpty) {
      return MockReply.message('Request not found.', statusCode: 404);
    }
    if (matches.first['status'] != 'Pending') {
      return MockReply.message(
        'Only pending requests can be deleted.',
        statusCode: 422,
      );
    }
    _myVacations.remove(matches.first);
    return MockReply.message('Request deleted successfully');
  }

  MockReply _allRequests(_MockRequest request) => MockReply({
    'all': _teamVacations,
    'pending': _teamVacations
        .where((item) => item['status'] == 'Pending')
        .toList(),
  });

  MockReply _updateVacation(_MockRequest request) {
    final status = request.string('status');
    if (status != 'Accepted' && status != 'Not Accept') {
      return _invalid('status', 'The selected status is invalid.');
    }
    final id = request.intParam('id');
    final matches = _teamVacations.where((item) => item['id'] == id);
    if (matches.isEmpty) {
      return MockReply.message('Request not found.', statusCode: 404);
    }
    matches.first
      ..['status'] = status
      ..['manager_time'] = _dateTime(DateTime.now());
    return MockReply.message('Request updated successfully');
  }

  // Wallet

  MockReply _userWallet(_MockRequest request) => MockReply({
    'wallet': {
      'available_balance': '5240.00',
      'over_time': '350.00',
      'total_deduction': '250.00',
      'salary': '8000.00',
      'bounce': '500.00',
      'created_at': '${_ymd(DateTime(_today.year, _today.month))}T00:00:00Z',
    },
    'this_month': {
      'total_earnings': '8850.00',
      'total_deduction': '250.00',
      'over_time_hours': '6',
      'payrole_date': _ymd(DateTime(_today.year, _today.month, 27)),
      'created_at': '${_ymd(DateTime(_today.year, _today.month))}T00:00:00Z',
    },
  });

  MockReply _walletDays(_MockRequest request) {
    final days = <Map<String, dynamic>>[];
    for (var offset = 1; days.length < 10 && offset < 30; offset++) {
      final day = _today.subtract(Duration(days: offset));
      if (day.weekday == DateTime.friday) continue;
      days.add({
        'date': _ymd(day),
        'salary_of_day': '307.69',
        'bonus': offset % 4 == 0 ? '100.00' : '0.00',
        'deduction': offset % 5 == 0 ? '50.00' : '0.00',
      });
    }
    return MockReply({
      'data': {'balance': '5240.00', 'days': days},
    });
  }

  // Complaints

  static const Set<String> _complaintTypes = {
    'complaint',
    'suggestion',
    'Meet Manger',
  };

  MockReply _complaintRequest(_MockRequest request) {
    final type = request.string('type');
    final note = request.string('user_note');
    if (!_complaintTypes.contains(type)) {
      return _invalid('type', 'The selected type is invalid.');
    }
    if (note == null) {
      return _invalid('user_note', 'The user note field is required.');
    }
    final user = request.user;
    _myComplaints.insert(0, {
      'id': _nextId++,
      'user_name': _profile['name'] ?? user.name,
      'section': 'Sales',
      'role': user.roleTitle,
      'type': type,
      'user_note': note,
      'admin_note': null,
      'status': 'Pending',
      'manager_time': null,
      'created_at': DateTime.now().toUtc().toIso8601String(),
    });
    return MockReply.message('Your request was sent successfully');
  }

  MockReply _allComplaints(_MockRequest request) => MockReply({
    'all': _teamComplaints,
    'pending': _teamComplaints
        .where((item) => item['status'] == 'Pending')
        .toList(),
  });

  MockReply _updateComplaint(_MockRequest request) {
    final status = request.string('status');
    final adminTime = request.string('admin_time');
    if (status != 'Accepted' && status != 'Not Accept') {
      return _invalid('status', 'The selected status is invalid.');
    }
    if (adminTime == null ||
        !RegExp(r'^\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}$').hasMatch(adminTime)) {
      return _invalid(
        'admin_time',
        'The admin time field must match the format Y-m-d H:i:s.',
      );
    }
    final id = request.intParam('id');
    final matches = _teamComplaints.where((item) => item['id'] == id);
    if (matches.isEmpty) {
      return MockReply.message('Complaint not found.', statusCode: 404);
    }
    matches.first
      ..['status'] = status
      ..['admin_note'] = request.string('admin_note')
      ..['manager_time'] = adminTime;
    return MockReply.message('Complaint updated successfully');
  }

  // Tasks

  static const Map<String, String> _taskStatusLabels = {
    'pending': 'Pending',
    'in_progress': 'In progress',
    'done': 'Done',
  };

  bool _isAssignee(Map<String, dynamic> task, _Persona user) =>
      (task['assignees'] as List).any(
        (assignee) => assignee is Map && assignee['id'] == user.id,
      );

  bool _canUpdateTask(Map<String, dynamic> task, _Persona user) =>
      user.isManagement || _isAssignee(task, user);

  MockReply _tasksList(_MockRequest request) {
    final status = request.query('status');
    if (status != null && !_taskStatusLabels.containsKey(status)) {
      return _invalid('status', 'The selected status is invalid.');
    }
    return MockReply({
      'can_create': request.user.isManagement,
      'can_update': true,
      'data': status == null
          ? _tasks
          : _tasks.where((task) => task['status'] == status).toList(),
    });
  }

  MockReply _taskDetails(_MockRequest request) {
    final id = request.intParam('id');
    final matches = _tasks.where((task) => task['id'] == id);
    if (matches.isEmpty) {
      return MockReply.message('Task not found.', statusCode: 404);
    }
    return MockReply({
      'data': matches.first,
      'can_update': _canUpdateTask(matches.first, request.user),
    });
  }

  MockReply _updateTaskStatus(_MockRequest request) {
    final status = request.string('status');
    if (!_taskStatusLabels.containsKey(status)) {
      return _invalid('status', 'The selected status is invalid.');
    }
    final id = request.intParam('id');
    final matches = _tasks.where((task) => task['id'] == id);
    if (matches.isEmpty) {
      return MockReply.message('Task not found.', statusCode: 404);
    }
    if (!_canUpdateTask(matches.first, request.user)) {
      return MockReply.message(
        'You are not allowed to update this task.',
        statusCode: 403,
      );
    }
    matches.first
      ..['status'] = status
      ..['status_label'] = _taskStatusLabels[status];
    return MockReply.message('Task status updated successfully');
  }

  // FitExpert

  MockReply _syncPrograms(_MockRequest request) {
    _syncRuns++;
    return MockReply({
      'message': 'Programs synced successfully',
      'records_inserted': _syncRuns == 1 ? 42 : 3,
      'records_skipped': _syncRuns == 1 ? 7 : 46,
    });
  }

  // Seed data

  void _seed() {
    final now = DateTime.now();

    for (var offset = 1; _attendanceRecords.length < 10 && offset < 30; offset++) {
      final day = _today.subtract(Duration(days: offset));
      if (day.weekday == DateTime.friday) continue;
      final delay = offset % 4 == 0 ? 12 : 0;
      _attendanceRecords.add({
        'id': 100 + offset,
        'date': _ymd(day),
        'attend': _time(DateTime(day.year, day.month, day.day, 9, delay, 12)),
        'leave': _time(DateTime(day.year, day.month, day.day, 17, 4, 40)),
        'delay': '$delay',
        'points': delay > 0 ? '0' : '1',
        'user_name': 'Ahmed Hassan',
        'time_in_SSt': delay > 0 ? '7 hr: 52m' : '8 hr: 04m',
        'asked_note': delay > 0 ? 'Traffic on the ring road' : null,
        'report_problems': null,
        'total_overtime_hours': offset % 3 == 0 ? '1:30' : null,
      });
    }

    DateTime daysAgo(int days, int hour, int minute) => _today
        .subtract(Duration(days: days))
        .copyWith(hour: hour, minute: minute);
    final lastWeek = daysAgo(7, 10, 24);
    final lastMonth = daysAgo(30, 11, 5);
    final yesterday = daysAgo(1, 14, 40);
    _myVacations.addAll([
      {
        'id': 41,
        'section': 'Sales',
        'role': 'Agent',
        'user_name': 'Ahmed Hassan',
        'start_date': _ymd(yesterday),
        'end_date': _ymd(yesterday),
        'days_count': 1,
        'hours': 3,
        'from_time': '09:00',
        'to_time': '11:30',
        'requests': '09:00 - 11:30',
        'note': 'Doctor',
        'status': 'Pending',
        'type': 'Permission',
        'created_at': yesterday.toUtc().toIso8601String(),
      },
      {
        'id': 37,
        'section': 'Sales',
        'role': 'Agent',
        'user_name': 'Ahmed Hassan',
        'start_date': _ymd(lastWeek),
        'end_date': _ymd(lastWeek.add(const Duration(days: 1))),
        'days_count': 2,
        'note': 'Medical report attached',
        'admin_note': 'Get well soon',
        'status': 'Accepted',
        'type': 'Sick',
        'created_at': lastWeek.toUtc().toIso8601String(),
      },
      {
        'id': 29,
        'section': 'Sales',
        'role': 'Agent',
        'user_name': 'Ahmed Hassan',
        'start_date': _ymd(lastMonth),
        'end_date': _ymd(lastMonth),
        'days_count': 1,
        'note': 'Family trip',
        'admin_note': 'Busy week, please pick another day',
        'status': 'Not Accept',
        'type': 'Regular',
        'created_at': lastMonth.toUtc().toIso8601String(),
      },
    ]);

    final tomorrow = _today.add(const Duration(days: 1));
    _teamVacations.addAll([
      {
        'id': 52,
        'section': 'Sales',
        'role': 'Agent',
        'user_name': 'Mona Samir',
        'start_date': _ymd(tomorrow),
        'end_date': _ymd(tomorrow),
        'days_count': 1,
        'note': 'Family emergency',
        'status': 'Pending',
        'type': 'Emergency',
        'created_at': now.toUtc().toIso8601String(),
      },
      {
        'id': 53,
        'section': 'Sales',
        'role': 'Agent',
        'user_name': 'Karim Nabil',
        'start_date': _ymd(tomorrow),
        'end_date': _ymd(tomorrow),
        'days_count': 1,
        'hours': 2,
        'from_time': '13:00',
        'to_time': '15:00',
        'requests': '13:00 - 15:00',
        'note': 'Bank appointment',
        'status': 'Pending',
        'type': 'Permission',
        'created_at': now.toUtc().toIso8601String(),
      },
      {
        'id': 47,
        'section': 'Sales',
        'role': 'Agent',
        'user_name': 'Ahmed Hassan',
        'start_date': _ymd(lastWeek),
        'end_date': _ymd(lastWeek.add(const Duration(days: 1))),
        'days_count': 2,
        'note': 'Medical report attached',
        'status': 'Accepted',
        'manager_time': _dateTime(lastWeek),
        'type': 'Sick',
        'created_at': lastWeek.toUtc().toIso8601String(),
      },
    ]);

    _myComplaints.addAll([
      {
        'id': 12,
        'user_name': 'Ahmed Hassan',
        'section': 'Sales',
        'role': 'Agent',
        'type': 'suggestion',
        'user_note': 'Add a second coffee machine on the 3rd floor.',
        'admin_note': 'Ordered, arriving next week.',
        'status': 'Accepted',
        'manager_time': null,
        'created_at': lastWeek.toUtc().toIso8601String(),
      },
      {
        'id': 15,
        'user_name': 'Ahmed Hassan',
        'section': 'Sales',
        'role': 'Agent',
        'type': 'complaint',
        'user_note': 'The night shift schedule changed without notice.',
        'admin_note': null,
        'status': 'Pending',
        'manager_time': null,
        'created_at': yesterday.toUtc().toIso8601String(),
      },
    ]);

    _teamComplaints.addAll([
      {
        'id': 21,
        'user_name': 'Mona Samir',
        'section': 'Sales',
        'role': 'Agent',
        'type': 'Meet Manger',
        'user_note': 'I would like to discuss my career path.',
        'admin_note': null,
        'status': 'Pending',
        'manager_time': null,
        'created_at': now.toUtc().toIso8601String(),
      },
      {
        'id': 22,
        'user_name': 'Karim Nabil',
        'section': 'Sales',
        'role': 'Agent',
        'type': 'complaint',
        'user_note': 'My headset keeps disconnecting during calls.',
        'admin_note': null,
        'status': 'Pending',
        'manager_time': null,
        'created_at': yesterday.toUtc().toIso8601String(),
      },
      {
        'id': 18,
        'user_name': 'Ahmed Hassan',
        'section': 'Sales',
        'role': 'Agent',
        'type': 'suggestion',
        'user_note': 'Add a second coffee machine on the 3rd floor.',
        'admin_note': 'Ordered, arriving next week.',
        'status': 'Accepted',
        'manager_time': _dateTime(lastWeek),
        'created_at': lastWeek.toUtc().toIso8601String(),
      },
    ]);

    Map<String, dynamic> task(
      int id,
      String title,
      String description,
      String status,
      String priority,
      int dueInDays,
      List<Map<String, dynamic>> assignees,
    ) => {
      'id': id,
      'title': title,
      'description': description,
      'status': status,
      'status_label': _taskStatusLabels[status],
      'priority': priority,
      'priority_label': '${priority[0].toUpperCase()}${priority.substring(1)}',
      'due_date': _ymd(_today.add(Duration(days: dueInDays))),
      'company': {'id': 2, 'name': 'Main branch'},
      'section': {'id': 3, 'name': 'Sales'},
      'creator': {'id': 8, 'name': 'Sara Adel'},
      'assignees': assignees,
    };
    const ahmed = {'id': 15, 'name': 'Ahmed Hassan'};
    const karim = {'id': 17, 'name': 'Karim Nabil'};
    _tasks.addAll([
      task(
        1,
        'Prepare the weekly sales report',
        'Summarize calls, conversions and follow-ups for the team meeting.',
        'pending',
        'high',
        2,
        [ahmed],
      ),
      task(
        2,
        'Update CRM contacts',
        'Merge duplicates and fill in missing phone numbers.',
        'in_progress',
        'medium',
        5,
        [ahmed, karim],
      ),
      task(
        3,
        'Shadow a new agent',
        'Sit with the new hire for two calls and share feedback.',
        'done',
        'low',
        -1,
        [ahmed],
      ),
      task(
        4,
        'Audit call recordings',
        'Review five recordings from last week against the checklist.',
        'pending',
        'high',
        3,
        [karim],
      ),
    ]);

    var notificationId = 0;
    Map<String, dynamic> notification(
      String type,
      String title,
      String body,
      DateTime createdAt, {
      Map<String, dynamic>? task,
      bool read = false,
    }) => {
      'id': '${(++notificationId).toRadixString(16).padLeft(8, '0')}-'
          'b5a1-4c9e-9d3f-mock00000000',
      'read': read,
      'type': type,
      'title': title,
      'body': body,
      'task': task,
      'created_at': createdAt.toUtc().toIso8601String(),
      'user_id': '15',
    };
    final sameDay = now.subtract(Duration(minutes: math.min(30, now.hour * 60 + now.minute)));
    _notifications.addAll([
      notification(
        'task',
        'New task assigned',
        'Prepare the weekly sales report',
        sameDay,
        task: {'id': 1, 'title': 'Prepare the weekly sales report', 'due_date': _ymd(_today.add(const Duration(days: 2)))},
      ),
      notification(
        'vacation',
        'Leave approved',
        'Your sick leave was accepted.',
        sameDay,
      ),
      for (var day = 1; day <= 22; day++)
        switch (day % 4) {
          0 => notification(
            'complain',
            'Reply to your request',
            'Your manager replied to your suggestion.',
            now.subtract(Duration(days: day)),
            read: true,
          ),
          1 => notification(
            'vacation',
            'Permission recorded',
            'Your hourly permission was recorded.',
            now.subtract(Duration(days: day)),
            read: true,
          ),
          2 => notification(
            'issue',
            'Error registered',
            'A quality error was registered on your account.',
            now.subtract(Duration(days: day)),
            read: true,
          ),
          _ => notification(
            'general',
            'Company announcement',
            'The office closes early on Thursday.',
            now.subtract(Duration(days: day)),
            read: true,
          ),
        },
    ]);
  }

  // Helpers

  static DateTime get _today => DateUtils.dateOnly(DateTime.now());

  static String _ymd(DateTime date) => _ymdFormat.format(date);

  static String? _time(DateTime? time) =>
      time == null ? null : _timeFormat.format(time);

  static String _dateTime(DateTime time) =>
      DateFormat('yyyy-MM-dd HH:mm:ss').format(time);

  static String _duration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    return '${duration.inHours} hr: ${minutes}m';
  }

  static int? _minutesOf(String? time) {
    final match = RegExp(r'^(\d{1,2}):(\d{2})$').firstMatch(time ?? '');
    if (match == null) return null;
    return int.parse(match.group(1)!) * 60 + int.parse(match.group(2)!);
  }

  static double _distanceMeters(
    double latitude1,
    double longitude1,
    double latitude2,
    double longitude2,
  ) {
    const earthRadius = 6371000.0;
    double radians(double degrees) => degrees * math.pi / 180;
    final deltaLatitude = radians(latitude2 - latitude1);
    final deltaLongitude = radians(longitude2 - longitude1);
    final a =
        math.sin(deltaLatitude / 2) * math.sin(deltaLatitude / 2) +
        math.cos(radians(latitude1)) *
            math.cos(radians(latitude2)) *
            math.sin(deltaLongitude / 2) *
            math.sin(deltaLongitude / 2);
    return 2 * earthRadius * math.asin(math.sqrt(a));
  }

  static MockReply _invalid(String field, String message) => MockReply({
    'message': message,
    'errors': {
      field: [message],
    },
  }, statusCode: 422);
}

class _Persona {
  _Persona(String email) : email = email.trim().toLowerCase();

  static const List<String> _hrPlan = [
    'users',
    'attendance',
    'salaries',
    'complaints',
  ];
  static const List<String> _proPlan = [
    ..._hrPlan,
    'programs',
    'messages',
    'team_performance',
    'tasks',
    'reports',
    'sales_targets',
    'crm',
    'errors',
    'customer_service',
    'quality_reviews',
    'transactions',
  ];
  static const List<String> _enterprisePlan = [
    ..._proPlan,
    'fitexpert',
    'multi_branch_management',
  ];

  /// Reads the persona back from `Bearer mock|<email>|<timestamp>`.
  static _Persona? fromAuthorization(Object? header) {
    final parts = '${header ?? ''}'.replaceFirst('Bearer ', '').split('|');
    if (parts.length < 2 || parts.first != 'mock') return null;
    return _Persona(parts[1]);
  }

  final String email;

  String get localPart => email.split('@').first;

  String get domain => email.contains('@') ? email.split('@').last : '';

  List<String> get _domainLabels => domain.split(RegExp('[.-]'));

  String get roleKind => localPart.contains('admin')
      ? 'admin'
      : localPart.contains('manager')
      ? 'manager'
      : 'agent';

  bool get isManagement => roleKind != 'agent';

  String get roleTitle => switch (roleKind) {
    'admin' => 'Admin',
    'manager' => 'Team Leader',
    _ => 'Agent',
  };

  /// The plan the server enforces.
  List<String> get features {
    if (_domainLabels.contains('hr') || localPart.contains('downgraded')) {
      return _hrPlan;
    }
    if (_domainLabels.contains('enterprise')) return _enterprisePlan;
    return _proPlan;
  }

  /// What `/login` reports; stale for the `downgraded` persona.
  List<String> get signInFeatures =>
      localPart.contains('downgraded') ? _proPlan : features;

  bool has(String feature) => features.contains(feature);

  int get id => switch (roleKind) {
    'admin' => 1,
    'manager' => 8,
    _ => 15,
  };

  String get name => switch (roleKind) {
    'admin' => 'Omar Fathy',
    'manager' => 'Sara Adel',
    _ => 'Ahmed Hassan',
  };

  String get companyName {
    if (identical(features, _hrPlan)) return 'HR Co';
    if (identical(features, _enterprisePlan)) return 'Enterprise Co';
    return 'Pro Co';
  }
}

typedef _Handler = MockReply Function(_MockRequest request);

class _Route {
  _Route(
    this.method,
    String template,
    this.handler, {
    this.feature,
    this.authenticated = true,
    this.managementOnly = false,
  }) : _names = [
         for (final match in _placeholder.allMatches(template)) match.group(1)!,
       ],
       _pattern = RegExp(
         '^${template.replaceAll(_placeholder, '([^/]+)')}\$',
       );

  static final RegExp _placeholder = RegExp(r'\{(\w+)\}');

  final String method;
  final _Handler handler;

  /// Tenant feature the endpoint needs; others get the tenant 403.
  final String? feature;
  final bool authenticated;
  final bool managementOnly;
  final List<String> _names;
  final RegExp _pattern;

  Map<String, String>? match(String method, String path) {
    if (method.toUpperCase() != this.method) return null;
    final match = _pattern.firstMatch(path);
    if (match == null) return null;
    return {
      for (var index = 0; index < _names.length; index++)
        _names[index]: Uri.decodeComponent(match.group(index + 1)!),
    };
  }
}

class _MockRequest {
  _MockRequest(this.options, this.params, this._persona);

  final RequestOptions options;
  final Map<String, String> params;
  final _Persona? _persona;

  /// The signed-in persona; only read on authenticated routes.
  _Persona get user => _persona!;

  Map<String, dynamic> get body => switch (options.data) {
    final Map<String, dynamic> data => data,
    _ => const {},
  };

  Map<String, String> get formFields => switch (options.data) {
    final FormData data => {
      for (final field in data.fields) field.key: field.value,
    },
    _ => const {},
  };

  Set<String> get formFiles => switch (options.data) {
    final FormData data => {for (final file in data.files) file.key},
    _ => const {},
  };

  /// A trimmed body value, or null when missing or blank.
  String? string(String key) {
    final value = body[key];
    if (value == null) return null;
    final text = '$value'.trim();
    return text.isEmpty ? null : text;
  }

  String? query(String key) => options.queryParameters[key]?.toString();

  int intParam(String key) => int.tryParse(params[key] ?? '') ?? -1;
}
