import 'package:flowbase/exports.dart';

class VacationsPage extends StatelessWidget {
  const VacationsPage({super.key, this.showBack = true});

  final bool showBack;

  /// The leave policy must be accepted before the first request.
  Future<void> _newRequest(BuildContext context, VacationsLoaded state) async {
    final cubit = context.read<VacationsCubit>();
    final vacations = state.vacations;
    if (vacations.needsPolicyAcknowledgement) {
      final agreed = await LeavePolicySheet.show(
        context,
        policy: vacations.instructions,
      );
      if (agreed != true || !context.mounted) return;
      if (!await cubit.acknowledgePolicy() || !context.mounted) return;
    }
    final submitted = await Navigator.of(context).pushNamed<bool>(
      AppRoutes.vacationRequest,
      arguments: vacations.requestTypes,
    );
    if (submitted == true && context.mounted) await cubit.load(silent: true);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<VacationsCubit, VacationsState>(
      listener: (context, state) {
        if (state case VacationsLoaded(:final message?)) {
          showAppSnackBar(context, message.text, type: message.type);
        }
      },
      builder: (context, state) => FeatureScaffold(
        title: AppStrings.navLeave,
        subtitle: AppStrings.leaveAndPermissionsSubtitle,
        icon: Icons.beach_access_rounded,
        showBack: showBack,
        body: switch (state) {
          VacationsLoading() => const LoadingPlaceholder(),
          VacationsError(:final failure) => FailurePlaceholder(
            failure: failure,
            onRetry: () => context.read<VacationsCubit>().load(),
          ),
          VacationsLoaded() => RefreshIndicator(
            onRefresh: () => context.read<VacationsCubit>().load(silent: true),
            child: _VacationsContent(
              state: state,
              onNewRequest: () => _newRequest(context, state),
            ),
          ),
        },
      ),
    );
  }
}

class _VacationsContent extends StatelessWidget {
  const _VacationsContent({
    required this.state,
    required this.onNewRequest,
  });

  final VacationsLoaded state;
  final VoidCallback onNewRequest;

  Future<void> _confirmDelete(BuildContext context, int id) async {
    final confirmed = await showConfirmationDialog(
      context,
      title: AppStrings.delete,
      message: AppStrings.deleteRequestConfirmation,
      confirmLabel: AppStrings.delete,
      isDestructive: true,
    );
    if (confirmed && context.mounted) {
      await context.read<VacationsCubit>().deleteRequest(id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final balance = state.balance;
    final notice = state.vacations.message;
    final requests = state.vacations.data;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 20.h),
      children: [
        if (notice != null) ...[
          Container(
            padding: EdgeInsets.all(12.r),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14.r),
              color: theme.colorScheme.primary.withValues(
                alpha: isDark ? 0.16 : 0.08,
              ),
              border: Border.all(
                color: theme.colorScheme.primary.withValues(alpha: 0.25),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.info_outline_rounded,
                  color: theme.colorScheme.primary,
                  size: 20.r,
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Text(
                    notice,
                    style: theme.textTheme.bodyMedium?.copyWith(height: 1.35),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 14.h),
        ],
        if (balance != null) ...[
          VacationBalanceCard(balance: balance),
          SizedBox(height: 14.h),
        ],
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: state.isAcknowledging ? null : onNewRequest,
            borderRadius: BorderRadius.circular(18.r),
            child: Ink(
              height: 52.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18.r),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color.lerp(
                      theme.colorScheme.primary,
                      Colors.white,
                      isDark ? 0.12 : 0.08,
                    )!,
                    theme.colorScheme.primary,
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: theme.colorScheme.primary.withValues(
                      alpha: isDark ? 0.3 : 0.22,
                    ),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Center(
                child: state.isAcknowledging
                    ? SizedBox.square(
                        dimension: 22.r,
                        child: const CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Colors.white,
                        ),
                      )
                    : Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.add_rounded,
                            color: Colors.white,
                            size: 22.r,
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            AppStrings.newRequest,
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ),
        SizedBox(height: 20.h),
        Row(
          children: [
            Expanded(
              child: Text(
                AppStrings.myRequests,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.2,
                ),
              ),
            ),
            if (requests.isNotEmpty)
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
                  color: theme.colorScheme.primary.withValues(
                    alpha: isDark ? 0.18 : 0.1,
                  ),
                ),
                child: Text(
                  '${requests.length}',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
          ],
        ),
        SizedBox(height: 12.h),
        if (requests.isEmpty)
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 28.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18.r),
              border: Border.all(color: AppDecorations.border(context)),
              color: theme.colorScheme.surface,
            ),
            child: Column(
              children: [
                Icon(
                  Icons.inbox_outlined,
                  size: 36.r,
                  color: AppDecorations.muted(context),
                ),
                SizedBox(height: 10.h),
                Text(
                  AppStrings.noRequests,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppDecorations.muted(context),
                    height: 1.35,
                  ),
                ),
              ],
            ),
          )
        else
          for (final request in requests) ...[
            VacationRequestTile(
              request: request,
              isBusy: state.deletingId == request.id,
              onDelete:
                  request.id != null &&
                      request.requestStatus == RequestStatus.pending
                  ? () => _confirmDelete(context, request.id!)
                  : null,
            ),
            SizedBox(height: 10.h),
          ],
      ],
    );
  }
}
