import 'dart:async';

import 'package:flowbase/exports.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit(
    this._getNotificationsUseCase,
    this._markNotificationsReadUseCase,
    this._deleteNotificationUseCase,
    this._deleteAllNotificationsUseCase,
  ) : super(const NotificationsState.loading());

  final GetNotificationsUseCase _getNotificationsUseCase;
  final MarkNotificationsReadUseCase _markNotificationsReadUseCase;
  final DeleteNotificationUseCase _deleteNotificationUseCase;
  final DeleteAllNotificationsUseCase _deleteAllNotificationsUseCase;

  /// Loads the first page, then marks everything as read since the list is
  /// now in front of the employee.
  Future<void> load({bool silent = false}) async {
    if (!silent || state is! NotificationsLoaded) {
      emit(const NotificationsState.loading());
    }
    final result = await _getNotificationsUseCase.excute(1);
    if (isClosed) return;
    result.fold((failure) => emit(NotificationsState.error(failure)), (
      response,
    ) {
      emit(
        NotificationsState.loaded(
          today: response.today,
          earlier: response.recent?.data ?? const [],
          hasMore: response.recent?.hasMore ?? false,
        ),
      );
      if ((response.unreadNotifications ?? 1) > 0) {
        unawaited(_markNotificationsReadUseCase.excute(const NoParams()));
      }
    });
  }

  Future<void> loadMore() async {
    final current = state;
    if (current is! NotificationsLoaded ||
        !current.hasMore ||
        current.isLoadingMore) {
      return;
    }
    emit(current.copyWith(isLoadingMore: true, actionError: null));
    final nextPage = current.page + 1;
    final result = await _getNotificationsUseCase.excute(nextPage);
    if (isClosed) return;
    final latest = state;
    if (latest is! NotificationsLoaded) return;
    result.fold(
      (failure) => emit(
        latest.copyWith(isLoadingMore: false, actionError: failure.message),
      ),
      (response) => emit(
        latest.copyWith(
          earlier: [...latest.earlier, ...?response.recent?.data],
          page: nextPage,
          hasMore: response.recent?.hasMore ?? false,
          isLoadingMore: false,
        ),
      ),
    );
  }

  /// Removes the item right away and puts it back if the backend refuses.
  Future<void> delete(NotificationModel notification) async {
    final current = state;
    final id = notification.id;
    if (current is! NotificationsLoaded || id == null) return;
    emit(
      current.copyWith(
        today: current.today.where((item) => item.id != id).toList(),
        earlier: current.earlier.where((item) => item.id != id).toList(),
        actionError: null,
      ),
    );
    final result = await _deleteNotificationUseCase.excute(id);
    if (isClosed) return;
    result.fold(
      (failure) => emit(current.copyWith(actionError: failure.message)),
      (_) {},
    );
  }

  Future<void> deleteAll(int userId) async {
    final current = state;
    if (current is! NotificationsLoaded) return;
    final result = await _deleteAllNotificationsUseCase.excute(userId);
    if (isClosed) return;
    result.fold(
      (failure) => emit(current.copyWith(actionError: failure.message)),
      (_) => emit(const NotificationsState.loaded(today: [], earlier: [])),
    );
  }
}
