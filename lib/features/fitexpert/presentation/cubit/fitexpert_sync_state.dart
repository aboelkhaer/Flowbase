import 'package:flowbase/exports.dart';

part 'fitexpert_sync_state.freezed.dart';

@freezed
sealed class FitExpertSyncState with _$FitExpertSyncState {
  const factory FitExpertSyncState.idle() = FitExpertSyncIdle;

  const factory FitExpertSyncState.syncing() = FitExpertSyncing;

  const factory FitExpertSyncState.synced(
    SyncProgramsModelResponse result,
    DateTime syncedAt,
  ) = FitExpertSynced;

  const factory FitExpertSyncState.failed(Failure failure) = FitExpertSyncFailed;
}
