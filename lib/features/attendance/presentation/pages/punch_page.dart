import 'package:flowbase/exports.dart';

class PunchPage extends StatelessWidget {
  const PunchPage({super.key, this.showBack = true});

  final bool showBack;

  bool _isLocationFailure(Failure failure) =>
      failure.code == DataSource.locationServiceDisabled.code ||
      failure.code == DataSource.locationPermissionDenied.code;

  Future<void> _onFeedback(BuildContext context, PunchFeedback feedback) async {
    final cubit = context.read<PunchCubit>();
    switch (feedback) {
      case PunchSucceeded(:final message):
        showAppSnackBar(context, message, type: SnackBarType.success);
      case PunchFailed(:final failure):
        showAppSnackBar(
          context,
          failure.message,
          type: SnackBarType.error,
          action: _isLocationFailure(failure)
              ? SnackBarAction(
                  label: AppStrings.openSettings,
                  textColor: Colors.white,
                  onPressed: () => cubit.openLocationSettings(failure),
                )
              : null,
        );
      case DelayReasonRequired(:final delayMinutes):
        final reason = await DelayReasonSheet.show(
          context,
          delayMinutes: delayMinutes,
        );
        if (reason != null) {
          await cubit.perform(PunchAction.clockIn, delayReason: reason);
        }
    }
  }

  @override
  Widget build(BuildContext context) {
    return FeatureScaffold(
      title: AppStrings.navAttendance,
      subtitle: AppStrings.punchInOutSubtitle,
      icon: Icons.fingerprint_rounded,
      showBack: showBack,
      body: BlocConsumer<PunchCubit, PunchState>(
        listenWhen: (previous, current) =>
            current is PunchReady && current.feedback != null,
        listener: (context, state) {
          if (state case PunchReady(:final feedback?)) {
            _onFeedback(context, feedback);
          }
        },
        builder: (context, state) => switch (state) {
          PunchLoading() => const LoadingPlaceholder(),
          PunchError(:final failure) => FailurePlaceholder(
            failure: failure,
            onRetry: () => context.read<PunchCubit>().load(),
          ),
          PunchReady(:final day, :final busyAction) => RefreshIndicator(
            onRefresh: () => context.read<PunchCubit>().load(silent: true),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 20.h),
              children: [
                PunchStatusCard(day: day),
                SizedBox(height: 18.h),
                PunchActions(day: day, busyAction: busyAction),
              ],
            ),
          ),
        },
      ),
    );
  }
}
