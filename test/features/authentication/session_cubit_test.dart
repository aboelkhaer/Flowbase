import 'package:flowbase/exports.dart';
import 'package:flutter_test/flutter_test.dart';

const _user = UserModel(
  id: 15,
  name: 'Ahmed',
  roleKind: 'agent',
  features: ['users', 'attendance'],
);

class _FakeAuthRepository implements AuthRepository {
  int refreshCalls = 0;
  int signOutCalls = 0;
  int clearCalls = 0;
  UserModel? cachedUser;
  Either<Failure, UserModel> refreshResult = Right(
    _user.copyWith(features: const ['users', 'attendance', 'tasks']),
  );

  @override
  Future<Either<Failure, UserModel>> refreshUser() async {
    refreshCalls++;
    return refreshResult;
  }

  @override
  Future<Either<Failure, Unit>> cacheUser(UserModel user) async {
    cachedUser = user;
    return const Right(unit);
  }

  @override
  Future<Either<Failure, Unit>> signOut() async {
    signOutCalls++;
    return const Right(unit);
  }

  @override
  Future<Either<Failure, Unit>> clearSession() async {
    clearCalls++;
    return const Right(unit);
  }

  @override
  Future<Either<Failure, UserModel?>> getCachedUser() async =>
      Right(cachedUser);

  @override
  Future<Either<Failure, UserModel>> signIn({
    required String email,
    required String password,
  }) => throw UnimplementedError();

  @override
  Future<Either<Failure, String?>> changePassword(
    ChangePasswordRequestBody body,
  ) => throw UnimplementedError();
}

void main() {
  late _FakeAuthRepository repository;
  late SessionEvents events;
  late SessionCubit cubit;

  setUp(() {
    repository = _FakeAuthRepository();
    events = SessionEvents();
    cubit = SessionCubit(
      RefreshUserUseCase(repository),
      CacheUserUseCase(repository),
      SignOutUseCase(repository),
      ClearSessionUseCase(repository),
      events,
    )..start(_user);
  });

  tearDown(() => cubit.close());

  Future<void> settle() => Future<void>.delayed(Duration.zero);

  test('an expired token ends the session with a reason', () async {
    events.add(const SessionExpired());
    await settle();

    expect(cubit.state.isSignedIn, isFalse);
    expect(cubit.state.endReason, AppStrings.sessionExpired);
    expect(repository.clearCalls, 1);
  });

  test('a deactivated account ends the session with the API message', () async {
    events.add(const AccountDeactivated('Your account is deactivated'));
    await settle();

    expect(cubit.state.isSignedIn, isFalse);
    expect(cubit.state.endReason, 'Your account is deactivated');
  });

  test('a tenant 403 refreshes features once per cooldown', () async {
    events
      ..add(const TenantFeatureDisabled('/tasks'))
      ..add(const TenantFeatureDisabled('/tasks/1'));
    await settle();

    expect(repository.refreshCalls, 1);
    expect(cubit.state.user?.features, ['users', 'attendance', 'tasks']);
  });

  test('a failed refresh keeps the current user', () async {
    repository.refreshResult = Left(DataSource.noInternetConnection.getFailure());

    await cubit.refresh();

    expect(cubit.state.user, _user);
  });

  test('home features replace stale ones and are cached', () async {
    await cubit.syncFeatures(const ['users']);

    expect(cubit.state.access.hasFeature(AppFeature.attendance), isFalse);
    expect(repository.cachedUser?.features, ['users']);
  });

  test('identical home features change nothing', () async {
    await cubit.syncFeatures(const ['users', 'attendance']);

    expect(repository.cachedUser, isNull);
  });

  test('signing out clears the session without an end reason', () async {
    await cubit.signOut();

    expect(repository.signOutCalls, 1);
    expect(cubit.state.isSignedIn, isFalse);
    expect(cubit.state.endReason, isNull);
  });
}
