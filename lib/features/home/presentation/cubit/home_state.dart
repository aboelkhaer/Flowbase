import 'package:flowbase/exports.dart';

part 'home_state.freezed.dart';

@freezed
sealed class HomeState with _$HomeState {
  const factory HomeState.loading() = HomeLoading;

  const factory HomeState.loaded(HomeDataModel data) = HomeLoaded;

  const factory HomeState.error(Failure failure) = HomeError;
}
