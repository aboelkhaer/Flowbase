import 'package:flowbase/exports.dart';

class ComplaintsReviewCubit extends Cubit<ComplaintsReviewState> {
  ComplaintsReviewCubit(this._getAllComplaintsUseCase)
    : super(const ComplaintsReviewState.loading());

  final GetAllComplaintsUseCase _getAllComplaintsUseCase;

  Future<void> load({bool silent = false}) async {
    final hadData = state is ComplaintsReviewLoaded;
    if (!silent || !hadData) emit(const ComplaintsReviewState.loading());
    final result = await _getAllComplaintsUseCase.excute(const NoParams());
    if (isClosed) return;
    result.fold((failure) {
      if (silent && hadData) return;
      emit(ComplaintsReviewState.error(failure));
    }, (complaints) => emit(ComplaintsReviewState.loaded(complaints)));
  }
}
