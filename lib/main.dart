import 'package:flowbase/app.dart';
import 'package:flowbase/exports.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (kDebugMode) Bloc.observer = const MyBlocObserver();

  await setupLocator();

  // Loaded before the first frame so dark-mode users never see a light flash.
  final themeCubit = sl<ThemeCubit>();
  await themeCubit.loadTheme();

  runApp(App(themeCubit: themeCubit, sessionCubit: sl<SessionCubit>()));
}
