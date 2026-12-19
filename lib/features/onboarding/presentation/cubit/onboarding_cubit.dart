import 'package:flowbase/exports.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit(this._completeOnboardingUseCase)
    : super(const OnboardingState());

  final CompleteOnboardingUseCase _completeOnboardingUseCase;

  static const int pageCount = 3;

  void setPage(int index) {
    if (index < 0 || index >= pageCount || isClosed) return;
    emit(state.copyWith(pageIndex: index));
  }

  bool get isLastPage => state.pageIndex >= pageCount - 1;

  /// Marks onboarding done locally, then the page navigates to sign-in.
  Future<void> finish() async {
    await _completeOnboardingUseCase.excute(const NoParams());
    if (!isClosed) emit(state.copyWith(completed: true));
  }
}
