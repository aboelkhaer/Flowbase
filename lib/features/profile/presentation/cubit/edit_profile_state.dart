import 'package:flowbase/exports.dart';

part 'edit_profile_state.freezed.dart';

@freezed
sealed class EditProfileState with _$EditProfileState {
  const factory EditProfileState.loading() = EditProfileLoading;

  const factory EditProfileState.loadFailed(Failure failure) =
      EditProfileLoadFailed;

  /// [saveError] is set once, on the state emitted when saving fails.
  const factory EditProfileState.editing(
    PersonalInformationModelResponse information, {
    @Default(false) bool isSaving,
    String? saveError,
  }) = EditProfileEditing;

  const factory EditProfileState.saved(String message) = EditProfileSaved;
}
