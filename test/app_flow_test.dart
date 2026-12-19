import 'dart:convert';

import 'package:flowbase/app.dart';
import 'package:flowbase/exports.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

class _OnlineNetworkInfo implements NetworkInfo {
  @override
  Future<bool> get isConnected async => true;
}

/// Always at the mock company's location.
class _AtTheOffice implements LocationService {
  @override
  Future<DeviceLocation> getCurrentLocation() async =>
      const DeviceLocation(latitude: 30.0444, longitude: 31.2357);

  @override
  Future<void> openSettings(LocationIssue issue) async {}
}

Map<String, Object> _savedSession(String email) => {
  'auth_token': 'mock|$email|1',
  'auth_user': jsonEncode({
    'id': 15,
    'name': 'Ahmed Hassan',
    'email': email,
    'roles': ['Agent'],
    'role_kind': 'agent',
    'permissions': ['read_attendances', 'read_vacations', 'read_complaints'],
    'features': ['users', 'attendance'],
    'can': {'read_tasks': false},
  }),
};

/// Boots the real app (DI, routes, Dio with the mock backend) on in-memory
/// preferences and a phone-sized screen.
Future<void> _launchApp(
  WidgetTester tester, {
  Map<String, Object> preferences = const {},
}) async {
  tester.view
    ..physicalSize = const Size(1170, 2532)
    ..devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  SharedPreferencesAsyncPlatform.instance =
      InMemorySharedPreferencesAsync.withData({
        // Returning users skip the product tour in these flows.
        'has_seen_onboarding': true,
        ...preferences,
      });
  await setupLocator();
  sl
    ..unregister<NetworkInfo>()
    ..registerLazySingleton<NetworkInfo>(_OnlineNetworkInfo.new)
    ..unregister<LocationService>()
    ..registerLazySingleton<LocationService>(_AtTheOffice.new);

  final themeCubit = sl<ThemeCubit>();
  await themeCubit.loadTheme();
  await tester.pumpWidget(
    App(themeCubit: themeCubit, sessionCubit: sl<SessionCubit>()),
  );
  expect(find.byType(SplashPage), findsOneWidget);

  await tester.pump(const Duration(seconds: 3));
  await tester.pumpAndSettle();
}

Future<void> _signIn(
  WidgetTester tester,
  String email, {
  String password = 'secret123',
}) async {
  await tester.enterText(find.byType(TextFormField).first, email);
  await tester.enterText(find.byType(TextFormField).last, password);
  await tester.tap(find.widgetWithText(ElevatedButton, AppStrings.signIn));
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));
  await tester.pumpAndSettle();
}

Future<void> _openMore(WidgetTester tester) async {
  await _tapAndSettle(tester, find.byTooltip(AppStrings.allTools));
  expect(find.byType(MorePage), findsOneWidget);
}

Finder get _moreList => find
    .descendant(of: find.byType(MorePage), matching: find.byType(Scrollable))
    .first;

/// Titles of every module listed on the More tab.
Future<List<String>> _homeModuleTitles(WidgetTester tester) async {
  await _openMore(tester);
  final titles = <String>[];
  ScrollPosition position() =>
      tester.state<ScrollableState>(_moreList).position;
  while (true) {
    for (final tile in tester.widgetList<HomeMenuTile>(
      find.descendant(of: find.byType(MorePage), matching: find.byType(HomeMenuTile)),
    )) {
      if (!titles.contains(tile.title)) titles.add(tile.title);
    }
    if (position().pixels >= position().maxScrollExtent) break;
    await tester.drag(_moreList, const Offset(0, -300));
    await tester.pumpAndSettle();
  }
  // Drop account shortcuts from the module list assertion set.
  return titles
      .where(
        (title) =>
            title != AppStrings.profile &&
            title != AppStrings.notifications &&
            title != AppStrings.settings,
      )
      .toList();
}

Future<void> _openHomeModule(WidgetTester tester, String title) async {
  await _openMore(tester);
  final tile = find.byWidgetPredicate(
    (widget) => widget is HomeMenuTile && widget.title == title,
  );
  await tester.scrollUntilVisible(tile, 200, scrollable: _moreList);
  await tester.tap(tile);
  await tester.pumpAndSettle();
}

Future<void> _tapAndSettle(WidgetTester tester, Finder finder) async {
  // SnackBars sit above bottom actions and are not cleared by pumpAndSettle.
  for (final element in find.byType(Scaffold).evaluate()) {
    ScaffoldMessenger.maybeOf(element)?.hideCurrentSnackBar();
  }
  await tester.pump();
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));
  await tester.pumpAndSettle();
}

void main() {
  tearDown(() => sl.reset());

  testWidgets('first launch shows onboarding before sign in', (tester) async {
    await _launchApp(tester, preferences: {'has_seen_onboarding': false});

    expect(find.byType(OnboardingPage), findsOneWidget);
    expect(find.text(AppStrings.onboardingAttendanceTitle), findsOneWidget);

    await tester.tap(find.text(AppStrings.skip));
    await tester.pumpAndSettle();

    expect(find.byType(SignInPage), findsOneWidget);
    expect(sl<AppPreferences>().hasSeenOnboarding(), isTrue);
  });

  testWidgets('an HR-only agent signs in and sees only HR modules', (
    tester,
  ) async {
    await _launchApp(tester);
    expect(find.byType(SignInPage), findsOneWidget);

    await _signIn(tester, 'ahmed@hr-co.test');

    expect(find.byType(HomePage), findsOneWidget);
    expect(sl<AppPreferences>().getToken(), startsWith('mock|'));
    expect(find.text(AppStrings.todayAttendance), findsOneWidget);
    expect(find.text(AppStrings.leaveBalances), findsOneWidget);
    expect(find.text(AppStrings.salarySnapshot), findsOneWidget);
    expect(await _homeModuleTitles(tester), [
      AppStrings.punchInOut,
      AppStrings.myAttendance,
      AppStrings.leaveAndPermissions,
      AppStrings.wallet,
      AppStrings.complaints,
    ]);
  });

  testWidgets('an enterprise manager also gets management modules', (
    tester,
  ) async {
    await _launchApp(tester);
    await _signIn(tester, 'sara.manager@enterprise.test');

    expect(
      await _homeModuleTitles(tester),
      containsAll([
        AppStrings.leaveApprovals,
        AppStrings.complaintsReview,
        AppStrings.tasks,
        AppStrings.fitExpertSync,
      ]),
    );
  });

  testWidgets('backend sign-in errors are shown as sent', (tester) async {
    await _launchApp(tester);

    await _signIn(tester, 'unknown@pro.test');
    expect(find.text('This email is incorrect'), findsOneWidget);

    await _signIn(tester, 'ahmed@pro.test', password: 'wrong');
    expect(find.text('Wrong Password'), findsOneWidget);

    await _signIn(tester, 'deactivated@pro.test');
    expect(find.text(ApiMessages.accountDeactivated), findsOneWidget);

    expect(find.byType(SignInPage), findsOneWidget);
    expect(sl<AppPreferences>().getToken(), isNull);
  });

  testWidgets('invalid form input never reaches the cubit', (tester) async {
    await _launchApp(tester);

    await tester.enterText(find.byType(TextFormField).first, 'not-an-email');
    await tester.tap(find.widgetWithText(ElevatedButton, AppStrings.signIn));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.emailInvalid), findsOneWidget);
    expect(find.text(AppStrings.passwordRequired), findsOneWidget);
    expect(find.byType(SignInPage), findsOneWidget);
  });

  testWidgets('a module outside the plan is locked without actions', (
    tester,
  ) async {
    await _launchApp(tester);
    await _signIn(tester, 'ahmed@hr-co.test');

    AppRouter.navigatorKey.currentState!.pushNamed(AppRoutes.tasks);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.featureNotEnabledError), findsOneWidget);
    expect(find.text(AppStrings.retry), findsNothing);
    expect(find.byType(ChoiceChip), findsNothing);
  });

  testWidgets('a stale feature list is replaced by the one from home', (
    tester,
  ) async {
    await _launchApp(tester);
    await _signIn(tester, 'downgraded@pro.test');

    expect(find.byType(HomePage), findsOneWidget);
    expect(await _homeModuleTitles(tester), isNot(contains(AppStrings.tasks)));
    expect(
      sl<SessionCubit>().state.user?.features,
      ['users', 'attendance', 'salaries', 'complaints'],
    );
  });

  testWidgets(
    'a saved session is refreshed; settings toggles theme and signs out',
    (tester) async {
      await _launchApp(tester, preferences: _savedSession('ahmed@pro.test'));

      expect(find.byType(HomePage), findsOneWidget);
      // `/permission` replaced the cached features with the Pro plan.
      expect(await _homeModuleTitles(tester), contains(AppStrings.tasks));

      await _tapAndSettle(
        tester,
        find.descendant(
          of: find.byType(MorePage),
          matching: find.text(AppStrings.settings),
        ),
      );
      expect(find.byType(SettingsPage), findsOneWidget);

      await tester.tap(find.byType(SwitchListTile));
      await tester.pumpAndSettle();
      expect(sl<AppPreferences>().isDarkMode(), isTrue);
      expect(
        Theme.of(tester.element(find.byType(SettingsPage))).brightness,
        Brightness.dark,
      );

      await tester.tap(find.text(AppStrings.signOut));
      await tester.pumpAndSettle();
      await _tapAndSettle(
        tester,
        find.widgetWithText(TextButton, AppStrings.signOut),
      );

      expect(find.byType(SignInPage), findsOneWidget);
      expect(sl<AppPreferences>().getToken(), isNull);
      expect(sl<AppPreferences>().isDarkMode(), isTrue);
    },
  );

  testWidgets('a rejected saved token returns to sign in with the reason', (
    tester,
  ) async {
    await _launchApp(tester, preferences: _savedSession('expired@pro.test'));

    expect(find.byType(SignInPage), findsOneWidget);
    expect(find.text(AppStrings.sessionExpired), findsOneWidget);
    expect(sl<AppPreferences>().getToken(), isNull);
  });

  testWidgets('punch flow: clock in, break, clock out, overtime', (
    tester,
  ) async {
    await _launchApp(tester, preferences: _savedSession('ahmed@pro.test'));
    await _openHomeModule(tester, AppStrings.punchInOut);
    expect(find.text(AppStrings.notClockedIn), findsOneWidget);

    await _tapAndSettle(
      tester,
      find.widgetWithText(ElevatedButton, AppStrings.clockIn),
    );
    // The mock asks for a reason after 09:15.
    if (find.byType(DelayReasonSheet).evaluate().isNotEmpty) {
      await tester.enterText(
        find.descendant(
          of: find.byType(DelayReasonSheet),
          matching: find.byType(TextFormField),
        ),
        'Traffic on the ring road',
      );
      await _tapAndSettle(
        tester,
        find.descendant(
          of: find.byType(DelayReasonSheet),
          matching: find.text(AppStrings.confirmClockIn),
        ),
      );
    }
    expect(find.text(AppStrings.onShift), findsOneWidget);

    await _tapAndSettle(tester, find.text(AppStrings.startBreak));
    expect(find.text(AppStrings.onBreak), findsOneWidget);

    await _tapAndSettle(tester, find.text(AppStrings.endBreak));
    expect(find.text(AppStrings.onShift), findsOneWidget);

    await _tapAndSettle(
      tester,
      find.widgetWithText(ElevatedButton, AppStrings.clockOut),
    );
    expect(find.text(AppStrings.shiftFinished), findsWidgets);

    await _tapAndSettle(tester, find.text(AppStrings.startOvertime));
    expect(find.text(AppStrings.onOvertime), findsOneWidget);

    await _tapAndSettle(tester, find.text(AppStrings.endOvertime));
    expect(
      find.textContaining('Overtime ended · ${AppStrings.overtimeBonus}'),
      findsOneWidget,
    );
  });
}
