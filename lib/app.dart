import 'package:flowbase/exports.dart';

class App extends StatelessWidget {
  const App({super.key, required this.themeCubit, required this.sessionCubit});

  final ThemeCubit themeCubit;
  final SessionCubit sessionCubit;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ThemeCubit>.value(value: themeCubit),
        BlocProvider<SessionCubit>.value(value: sessionCubit),
      ],
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, _) => BlocListener<SessionCubit, SessionState>(
          listenWhen: (previous, current) =>
              previous.isSignedIn && !current.isSignedIn,
          listener: _onSessionEnded,
          child: BlocBuilder<ThemeCubit, ThemeState>(
            builder: (context, state) => MaterialApp(
              title: AppStrings.appName,
              debugShowCheckedModeBanner: false,
              navigatorKey: AppRouter.navigatorKey,
              theme: AppTheme.light,
              darkTheme: AppTheme.dark,
              themeMode: state.themeMode,
              initialRoute: AppRoutes.splash,
              onGenerateRoute: AppRouter.onGenerateRoute,
            ),
          ),
        ),
      ),
    );
  }

  /// Sign-out, an expired token or a deactivated account all land here.
  static void _onSessionEnded(BuildContext context, SessionState state) {
    final navigator = AppRouter.navigatorKey.currentState;
    if (navigator == null) return;
    navigator.pushNamedAndRemoveUntil(AppRoutes.signIn, (_) => false);
    if (state.endReason case final reason?) {
      showAppSnackBar(navigator.context, reason, type: SnackBarType.error);
    }
  }
}
