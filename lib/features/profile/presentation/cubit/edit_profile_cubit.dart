import 'package:flowbase/exports.dart';

class EditProfileCubit extends Cubit<EditProfileState> {
  EditProfileCubit(
    this._getPersonalInformationUseCase,
    this._updateProfileUseCase,
  ) : super(const EditProfileState.loading());

  final GetPersonalInformationUseCase _getPersonalInformationUseCase;
  final UpdateProfileUseCase _updateProfileUseCase;

  Future<void> load() async {
    emit(const EditProfileState.loading());
    final result = await _getPersonalInformationUseCase.excute(
      const NoParams(),
    );
    if (isClosed) return;
    result.fold(
      (failure) => emit(EditProfileState.loadFailed(failure)),
      (information) => emit(EditProfileState.editing(information)),
    );
  }

  Future<void> save(UpdateProfileParams params) async {
    final current = state;
    if (current is! EditProfileEditing || current.isSaving) return;
    emit(current.copyWith(isSaving: true, saveError: null));
    final result = await _updateProfileUseCase.excute(params);
    if (isClosed) return;
    result.fold(
      (failure) => emit(
        current.copyWith(isSaving: false, saveError: failure.message),
      ),
      (message) =>
          emit(EditProfileState.saved(message ?? AppStrings.profileUpdated)),
    );
  }
}
