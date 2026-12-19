import 'package:flowbase/exports.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:shared_preferences/shared_preferences.dart';

final GetIt sl = GetIt.instance;

/// Registers every dependency. Must complete before `runApp`.
///
/// Keep the layer order below; each new feature adds one line per layer
/// (see ARCHITECTURE.md).
Future<void> setupLocator() async {
  // a) Preferences
  final sharedPreferences = await SharedPreferencesWithCache.create(
    cacheOptions: const SharedPreferencesWithCacheOptions(
      allowList: AppPreferences.keys,
    ),
  );
  sl
    ..registerLazySingleton<SharedPreferencesWithCache>(() => sharedPreferences)
    ..registerLazySingleton<AppPreferences>(() => AppPreferences(sl()));

  // b) Network info and device services
  sl
    ..registerLazySingleton<InternetConnectionChecker>(
      () => InternetConnectionChecker.createInstance(
        addresses: NetworkInfoImpl.checkAddresses,
      ),
    )
    ..registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()))
    ..registerLazySingleton<SessionEvents>(SessionEvents.new)
    ..registerLazySingleton<PushTokenProvider>(
      () => const PlaceholderPushTokenProvider(),
    )
    ..registerLazySingleton<LocationService>(
      () => const GeolocatorLocationService(),
    );

  // c) DioFactory -> Dio -> ApiServices
  sl
    ..registerLazySingleton<DioFactory>(() => DioFactory(sl(), sl()))
    ..registerLazySingleton<Dio>(() => sl<DioFactory>().getDio())
    ..registerLazySingleton<ApiServices>(() => ApiServices(sl()));

  // d) DataSources
  sl
    ..registerLazySingleton<ThemeLocalDataSource>(
      () => ThemeLocalDataSourceImpl(sl()),
    )
    ..registerLazySingleton<OnboardingLocalDataSource>(
      () => OnboardingLocalDataSourceImpl(sl()),
    )
    ..registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<AuthLocalDataSource>(
      () => AuthLocalDataSourceImpl(sl()),
    )
    ..registerLazySingleton<HomeRemoteDataSource>(
      () => HomeRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<ProfileRemoteDataSource>(
      () => ProfileRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<NotificationsRemoteDataSource>(
      () => NotificationsRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<AttendanceRemoteDataSource>(
      () => AttendanceRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<VacationsRemoteDataSource>(
      () => VacationsRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<WalletRemoteDataSource>(
      () => WalletRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<ComplaintsRemoteDataSource>(
      () => ComplaintsRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<TasksRemoteDataSource>(
      () => TasksRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<FitExpertRemoteDataSource>(
      () => FitExpertRemoteDataSourceImpl(sl()),
    );

  // e) Repositories
  sl
    ..registerLazySingleton<ThemeRepository>(() => ThemeRepositoryImpl(sl()))
    ..registerLazySingleton<OnboardingRepository>(
      () => OnboardingRepositoryImpl(sl()),
    )
    ..registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(sl(), sl(), sl(), sl()),
    )
    ..registerLazySingleton<HomeRepository>(
      () => HomeRepositoryImpl(sl(), sl()),
    )
    ..registerLazySingleton<ProfileRepository>(
      () => ProfileRepositoryImpl(sl(), sl()),
    )
    ..registerLazySingleton<NotificationsRepository>(
      () => NotificationsRepositoryImpl(sl(), sl()),
    )
    ..registerLazySingleton<AttendanceRepository>(
      () => AttendanceRepositoryImpl(sl(), sl(), sl()),
    )
    ..registerLazySingleton<VacationsRepository>(
      () => VacationsRepositoryImpl(sl(), sl()),
    )
    ..registerLazySingleton<WalletRepository>(
      () => WalletRepositoryImpl(sl(), sl()),
    )
    ..registerLazySingleton<ComplaintsRepository>(
      () => ComplaintsRepositoryImpl(sl(), sl()),
    )
    ..registerLazySingleton<TasksRepository>(
      () => TasksRepositoryImpl(sl(), sl()),
    )
    ..registerLazySingleton<FitExpertRepository>(
      () => FitExpertRepositoryImpl(sl(), sl()),
    );

  // f) UseCases
  sl
    // Theme
    ..registerLazySingleton(() => GetThemeUseCase(sl()))
    ..registerLazySingleton(() => ChangeThemeUseCase(sl()))
    // Onboarding
    ..registerLazySingleton(() => HasSeenOnboardingUseCase(sl()))
    ..registerLazySingleton(() => CompleteOnboardingUseCase(sl()))
    // Authentication and session
    ..registerLazySingleton(() => SignInUseCase(sl()))
    ..registerLazySingleton(() => SignOutUseCase(sl()))
    ..registerLazySingleton(() => GetCachedUserUseCase(sl()))
    ..registerLazySingleton(() => RefreshUserUseCase(sl()))
    ..registerLazySingleton(() => CacheUserUseCase(sl()))
    ..registerLazySingleton(() => ClearSessionUseCase(sl()))
    ..registerLazySingleton(() => ChangePasswordUseCase(sl()))
    // Home
    ..registerLazySingleton(() => GetHomeUseCase(sl()))
    // Profile
    ..registerLazySingleton(() => GetUserProfileUseCase(sl()))
    ..registerLazySingleton(() => GetPersonalInformationUseCase(sl()))
    ..registerLazySingleton(() => UpdateProfileUseCase(sl()))
    // Notifications
    ..registerLazySingleton(() => GetNotificationsUseCase(sl()))
    ..registerLazySingleton(() => MarkNotificationsReadUseCase(sl()))
    ..registerLazySingleton(() => DeleteNotificationUseCase(sl()))
    ..registerLazySingleton(() => DeleteAllNotificationsUseCase(sl()))
    // Attendance
    ..registerLazySingleton(() => GetCompanyDataUseCase(sl()))
    ..registerLazySingleton(() => PunchUseCase(sl()))
    ..registerLazySingleton(() => ToggleBreakUseCase(sl()))
    ..registerLazySingleton(() => ToggleOvertimeUseCase(sl()))
    ..registerLazySingleton(() => GetAttendanceUseCase(sl()))
    ..registerLazySingleton(() => ReportAttendanceProblemUseCase(sl()))
    ..registerLazySingleton(() => OpenLocationSettingsUseCase(sl()))
    // Leave and permissions
    ..registerLazySingleton(() => GetVacationsUseCase(sl()))
    ..registerLazySingleton(() => GetVacationBalanceUseCase(sl()))
    ..registerLazySingleton(() => AcknowledgeVacationPolicyUseCase(sl()))
    ..registerLazySingleton(() => SendVacationRequestUseCase(sl()))
    ..registerLazySingleton(() => DeleteVacationRequestUseCase(sl()))
    ..registerLazySingleton(() => GetAllRequestsUseCase(sl()))
    ..registerLazySingleton(() => ReviewVacationRequestUseCase(sl()))
    // Wallet
    ..registerLazySingleton(() => GetWalletSummaryUseCase(sl()))
    ..registerLazySingleton(() => GetWalletDaysUseCase(sl()))
    // Complaints
    ..registerLazySingleton(() => SendComplaintUseCase(sl()))
    ..registerLazySingleton(() => GetMyComplaintsUseCase(sl()))
    ..registerLazySingleton(() => GetAllComplaintsUseCase(sl()))
    ..registerLazySingleton(() => RespondToComplaintUseCase(sl()))
    // Tasks
    ..registerLazySingleton(() => GetTasksUseCase(sl()))
    ..registerLazySingleton(() => GetTaskUseCase(sl()))
    ..registerLazySingleton(() => UpdateTaskStatusUseCase(sl()))
    // FitExpert
    ..registerLazySingleton(() => SyncFitExpertProgramsUseCase(sl()));

  // g) Cubits: factories, so every screen gets a fresh instance. The session
  // is the one app-wide singleton.
  sl
    ..registerLazySingleton(() => SessionCubit(sl(), sl(), sl(), sl(), sl()))
    ..registerFactory(() => ThemeCubit(sl(), sl()))
    ..registerFactory(() => SplashCubit(sl(), sl(), sl()))
    ..registerFactory(() => OnboardingCubit(sl()))
    ..registerFactory(() => AuthCubit(sl()))
    ..registerFactory(() => ChangePasswordCubit(sl()))
    ..registerFactory(() => HomeCubit(sl()))
    ..registerFactory(() => ProfileCubit(sl()))
    ..registerFactory(() => EditProfileCubit(sl(), sl()))
    ..registerFactory(() => NotificationsCubit(sl(), sl(), sl(), sl()))
    ..registerFactory(() => PunchCubit(sl(), sl(), sl(), sl(), sl()))
    ..registerFactory(() => AttendanceHistoryCubit(sl()))
    ..registerFactory(() => ReportAttendanceProblemCubit(sl()))
    ..registerFactory(() => VacationsCubit(sl(), sl(), sl(), sl()))
    ..registerFactory(() => VacationRequestCubit(sl()))
    ..registerFactory(() => VacationApprovalsCubit(sl(), sl()))
    ..registerFactory(() => WalletCubit(sl(), sl()))
    ..registerFactory(() => ComplaintsCubit(sl()))
    ..registerFactory(() => SendComplaintCubit(sl()))
    ..registerFactory(() => ComplaintsReviewCubit(sl()))
    ..registerFactory(() => RespondToComplaintCubit(sl()))
    ..registerFactory(() => TasksCubit(sl()))
    ..registerFactory(() => TaskDetailsCubit(sl(), sl()))
    ..registerFactory(() => FitExpertSyncCubit(sl()));
}
