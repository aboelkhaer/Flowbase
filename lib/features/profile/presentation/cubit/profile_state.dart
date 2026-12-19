import 'package:flowbase/exports.dart';

part 'profile_state.freezed.dart';

@freezed
sealed class ProfileState with _$ProfileState {
  const factory ProfileState.loading() = ProfileLoading;

  const factory ProfileState.loaded(UserProfileModelResponse profile) =
      ProfileLoaded;

  const factory ProfileState.error(Failure failure) = ProfileError;
}
