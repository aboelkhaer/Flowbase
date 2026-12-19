import 'package:flowbase/exports.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this._getUserProfileUseCase)
    : super(const ProfileState.loading());

  final GetUserProfileUseCase _getUserProfileUseCase;

  /// [silent] keeps the current profile on screen while reloading.
  Future<void> getProfile({bool silent = false}) async {
    final hadData = state is ProfileLoaded;
    if (!silent || !hadData) emit(const ProfileState.loading());
    final result = await _getUserProfileUseCase.excute(const NoParams());
    if (isClosed) return;
    result.fold((failure) {
      if (silent && hadData) return;
      emit(ProfileState.error(failure));
    }, (profile) => emit(ProfileState.loaded(profile)));
  }
}
