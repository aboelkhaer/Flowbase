import 'package:flowbase/exports.dart';

class FitExpertSyncCubit extends Cubit<FitExpertSyncState> {
  FitExpertSyncCubit(this._syncFitExpertProgramsUseCase)
    : super(const FitExpertSyncState.idle());

  final SyncFitExpertProgramsUseCase _syncFitExpertProgramsUseCase;

  Future<void> sync() async {
    if (state is FitExpertSyncing) return;
    emit(const FitExpertSyncState.syncing());
    final result = await _syncFitExpertProgramsUseCase.excute(const NoParams());
    if (isClosed) return;
    result.fold(
      (failure) => emit(FitExpertSyncState.failed(failure)),
      (data) => emit(FitExpertSyncState.synced(data, DateTime.now())),
    );
  }
}
