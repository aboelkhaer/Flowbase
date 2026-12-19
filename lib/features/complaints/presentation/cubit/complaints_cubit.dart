import 'package:flowbase/exports.dart';

class ComplaintsCubit extends Cubit<ComplaintsState> {
  ComplaintsCubit(this._getMyComplaintsUseCase)
    : super(const ComplaintsState.loading());

  final GetMyComplaintsUseCase _getMyComplaintsUseCase;

  Future<void> load({bool silent = false}) async {
    final hadData = state is ComplaintsLoaded;
    if (!silent || !hadData) emit(const ComplaintsState.loading());
    final result = await _getMyComplaintsUseCase.excute(const NoParams());
    if (isClosed) return;
    result.fold((failure) {
      if (silent && hadData) return;
      emit(ComplaintsState.error(failure));
    }, (complaints) => emit(ComplaintsState.loaded(complaints)));
  }
}
