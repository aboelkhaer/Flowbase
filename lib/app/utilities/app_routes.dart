import 'package:flowbase/exports.dart';

abstract final class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String signIn = '/sign-in';
  static const String home = '/home';
  static const String settings = '/settings';

  // Account
  static const String profile = '/profile';
  static const String editProfile = '/profile/edit';
  static const String changePassword = '/change-password';
  static const String notifications = '/notifications';

  // HR
  static const String punch = '/attendance/punch';
  static const String attendanceHistory = '/attendance/history';
  static const String vacations = '/vacations';

  /// Arguments: the request types, `List<VacationTypeModel>`.
  static const String vacationRequest = '/vacations/new';
  static const String vacationApprovals = '/vacations/approvals';
  static const String wallet = '/wallet';
  static const String complaints = '/complaints';
  static const String complaintsReview = '/complaints/review';

  // Operations
  static const String tasks = '/tasks';

  /// Arguments: the task id, `int`.
  static const String taskDetails = '/tasks/details';

  // Integrations
  static const String fitExpertSync = '/fitexpert/sync';
}

/// Builds every named route; each screen's Cubit is created here and scoped
/// to its route.
abstract final class AppRouter {
  /// Lets app-level listeners navigate, e.g. back to sign-in when the session
  /// ends.
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final arguments = settings.arguments;
    final Widget page = switch (settings.name) {
      AppRoutes.splash => BlocProvider(
        create: (_) => sl<SplashCubit>()..checkAuthStatus(),
        child: const SplashPage(),
      ),
      AppRoutes.onboarding => BlocProvider(
        create: (_) => sl<OnboardingCubit>(),
        child: const OnboardingPage(),
      ),
      AppRoutes.signIn => BlocProvider(
        create: (_) => sl<AuthCubit>(),
        child: const SignInPage(),
      ),
      AppRoutes.home => MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => sl<HomeCubit>()..getHome()),
          BlocProvider(
            create: (context) {
              final cubit = sl<PunchCubit>();
              if (context.read<SessionCubit>().state.access.hasFeature(
                AppFeature.attendance,
              )) {
                cubit.load();
              }
              return cubit;
            },
          ),
          BlocProvider(create: (_) => sl<VacationsCubit>()),
          BlocProvider(create: (_) => sl<WalletCubit>()),
        ],
        child: const MainShellPage(),
      ),
      AppRoutes.settings => const SettingsPage(),
      AppRoutes.profile => BlocProvider(
        create: (_) => sl<ProfileCubit>()..getProfile(),
        child: const ProfilePage(),
      ),
      AppRoutes.editProfile => BlocProvider(
        create: (_) => sl<EditProfileCubit>()..load(),
        child: const EditProfilePage(),
      ),
      AppRoutes.changePassword => BlocProvider(
        create: (_) => sl<ChangePasswordCubit>(),
        child: const ChangePasswordPage(),
      ),
      AppRoutes.notifications => BlocProvider(
        create: (_) => sl<NotificationsCubit>()..load(),
        child: const NotificationsPage(),
      ),
      AppRoutes.punch => BlocProvider(
        create: (_) => sl<PunchCubit>()..load(),
        child: const PunchPage(),
      ),
      AppRoutes.attendanceHistory => BlocProvider(
        create: (_) => sl<AttendanceHistoryCubit>()..load(),
        child: const AttendanceHistoryPage(),
      ),
      AppRoutes.vacations => BlocProvider(
        create: (_) => sl<VacationsCubit>()..load(),
        child: const VacationsPage(),
      ),
      AppRoutes.vacationRequest => BlocProvider(
        create: (_) => sl<VacationRequestCubit>(),
        child: VacationRequestPage(
          types: arguments is List<VacationTypeModel>
              ? arguments
              : VacationTypeModel.documented,
        ),
      ),
      AppRoutes.vacationApprovals => BlocProvider(
        create: (_) => sl<VacationApprovalsCubit>()..load(),
        child: const VacationApprovalsPage(),
      ),
      AppRoutes.wallet => BlocProvider(
        create: (_) => sl<WalletCubit>()..load(),
        child: const WalletPage(),
      ),
      AppRoutes.complaints => BlocProvider(
        create: (_) => sl<ComplaintsCubit>()..load(),
        child: const ComplaintsPage(),
      ),
      AppRoutes.complaintsReview => BlocProvider(
        create: (_) => sl<ComplaintsReviewCubit>()..load(),
        child: const ComplaintsReviewPage(),
      ),
      AppRoutes.tasks => BlocProvider(
        create: (_) => sl<TasksCubit>()..load(),
        child: const TasksPage(),
      ),
      AppRoutes.taskDetails when arguments is int => BlocProvider(
        create: (_) => sl<TaskDetailsCubit>()..load(arguments),
        child: const TaskDetailsPage(),
      ),
      AppRoutes.fitExpertSync => BlocProvider(
        create: (_) => sl<FitExpertSyncCubit>(),
        child: const FitExpertSyncPage(),
      ),
      _ => const _UnknownRoutePage(),
    };
    // Typed so `pushNamed<bool>` callers get a matching Route<bool>.
    return switch (settings.name) {
      AppRoutes.vacationRequest || AppRoutes.editProfile =>
        MaterialPageRoute<bool>(builder: (_) => page, settings: settings),
      _ => MaterialPageRoute<dynamic>(builder: (_) => page, settings: settings),
    };
  }
}

class _UnknownRoutePage extends StatelessWidget {
  const _UnknownRoutePage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: const ErrorPlaceholder(
        message: AppStrings.pageNotFound,
        icon: Icons.explore_off_outlined,
      ),
    );
  }
}
