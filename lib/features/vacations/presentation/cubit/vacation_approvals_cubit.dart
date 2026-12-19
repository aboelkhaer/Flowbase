import 'package:flowbase/exports.dart';

class VacationApprovalsCubit extends Cubit<VacationApprovalsState> {
  VacationApprovalsCubit(
    this._getAllRequestsUseCase,
    this._reviewVacationRequestUseCase,
  ) : super(const VacationApprovalsState.loading());

  final GetAllRequestsUseCase _getAllRequestsUseCase;
  final ReviewVacationRequestUseCase _reviewVacationRequestUseCase;

  Future<void> load({bool silent = false}) async {
    final hadData = state is VacationApprovalsLoaded;
    if (!silent || !hadData) emit(const VacationApprovalsState.loading());
    final result = await _getAllRequestsUseCase.excute(const NoParams());
    if (isClosed) return;
    result.fold((failure) {
      if (silent && hadData) return;
      emit(VacationApprovalsState.error(failure));
    }, (requests) => emit(VacationApprovalsState.loaded(requests)));
  }

  Future<void> review({required int id, required bool accept}) async {
    final current = state;
    if (current is! VacationApprovalsLoaded || current.reviewingId != null) {
      return;
    }
    emit(current.copyWith(reviewingId: id, message: null));
    final result = await _reviewVacationRequestUseCase.excute(
      ReviewVacationRequestParams(id: id, accept: accept),
    );
    if (isClosed) return;
    await result.fold(
      (failure) async => emit(
        current.copyWith(
          reviewingId: null,
          message: UiMessage.error(failure.message),
        ),
      ),
      (message) async {
        final refreshed = await _getAllRequestsUseCase.excute(const NoParams());
        if (isClosed) return;
        emit(
          VacationApprovalsState.loaded(
            refreshed.fold((_) => current.requests, (requests) => requests),
            message: UiMessage.success(
              message ??
                  (accept
                      ? AppStrings.requestApproved
                      : AppStrings.requestRejected),
            ),
          ),
        );
      },
    );
  }
}
