import 'dart:developer' as developer;

import 'package:flowbase/exports.dart';

/// Logs Cubit/Bloc lifecycle events. Registered in debug builds only.
class MyBlocObserver extends BlocObserver {
  const MyBlocObserver();

  @override
  void onCreate(BlocBase<dynamic> bloc) {
    super.onCreate(bloc);
    _log('onCreate -- ${bloc.runtimeType}');
  }

  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
    _log(
      'onChange -- ${bloc.runtimeType}: '
      '${change.currentState} -> ${change.nextState}',
    );
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    _log(
      'onError -- ${bloc.runtimeType}',
      error: error,
      stackTrace: stackTrace,
    );
    super.onError(bloc, error, stackTrace);
  }

  @override
  void onClose(BlocBase<dynamic> bloc) {
    super.onClose(bloc);
    _log('onClose -- ${bloc.runtimeType}');
  }

  void _log(String message, {Object? error, StackTrace? stackTrace}) {
    developer.log(message, name: 'Bloc', error: error, stackTrace: stackTrace);
  }
}
