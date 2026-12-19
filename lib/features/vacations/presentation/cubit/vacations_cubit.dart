import 'package:flowbase/exports.dart';

class VacationsCubit extends Cubit<VacationsState> {
  VacationsCubit(
    this._getVacationsUseCase,
    this._getVacationBalanceUseCase,
    this._acknowledgeVacationPolicyUseCase,
    this._deleteVacationRequestUseCase,
  ) : super(const VacationsState.loading());

  final GetVacationsUseCase _getVacationsUseCase;
  final GetVacationBalanceUseCase _getVacationBalanceUseCase;
  final AcknowledgeVacationPolicyUseCase _acknowledgeVacationPolicyUseCase;
  final DeleteVacationRequestUseCase _deleteVacationRequestUseCase;

  Future<void> load({bool silent = false}) async {
    final hadData = state is VacationsLoaded;
    if (!silent || !hadData) emit(const VacationsState.loading());
    final (vacations, balance) = await (
      _getVacationsUseCase.excute(const NoParams()),
      _getVacationBalanceUseCase.excute(DateTime.now().year),
    ).wait;
    if (isClosed) return;
    vacations.fold(
      (failure) {
        if (silent && hadData) return;
        emit(VacationsState.error(failure));
      },
      (data) => emit(
        VacationsState.loaded(
          vacations: data,
          balance: balance.fold((_) => null, (value) => value),
        ),
      ),
    );
  }

  /// Records that the employee accepted the leave policy. Returns whether
  /// the request form can open.
  Future<bool> acknowledgePolicy() async {
    final current = state;
    if (current is! VacationsLoaded || current.isAcknowledging) return false;
    emit(current.copyWith(isAcknowledging: true, message: null));
    final result = await _acknowledgeVacationPolicyUseCase.excute(
      const NoParams(),
    );
    if (isClosed) return false;
    return result.fold(
      (failure) {
        emit(
          current.copyWith(
            isAcknowledging: false,
            message: UiMessage.error(failure.message),
          ),
        );
        return false;
      },
      (_) {
        emit(
          current.copyWith(
            isAcknowledging: false,
            vacations: current.vacations.copyWith(
              hasRead: true,
              mustAcknowledge: false,
            ),
          ),
        );
        return true;
      },
    );
  }

  Future<void> deleteRequest(int id) async {
    final current = state;
    if (current is! VacationsLoaded || current.deletingId != null) return;
    emit(current.copyWith(deletingId: id, message: null));
    final result = await _deleteVacationRequestUseCase.excute(id);
    if (isClosed) return;
    result.fold(
      (failure) => emit(
        current.copyWith(
          deletingId: null,
          message: UiMessage.error(failure.message),
        ),
      ),
      (message) {
        final remaining = current.vacations.data
            .where((request) => request.id != id)
            .toList();
        emit(
          current.copyWith(
            deletingId: null,
            vacations: current.vacations.copyWith(data: remaining),
            message: UiMessage.success(message ?? AppStrings.requestDeleted),
          ),
        );
      },
    );
  }
}
