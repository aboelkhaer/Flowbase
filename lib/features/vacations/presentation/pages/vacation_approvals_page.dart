import 'package:flowbase/exports.dart';

/// Manager review of leave and permission requests.
class VacationApprovalsPage extends StatelessWidget {
  const VacationApprovalsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: FeatureScaffold(
        title: AppStrings.leaveApprovals,
        subtitle: AppStrings.leaveApprovalsSubtitle,
        icon: Icons.fact_check_outlined,
        body: Column(
          children: [
            Material(
              color: AppDecorations.cardBg(context),
              child: const TabBar(
                tabs: [
                  Tab(text: AppStrings.pending),
                  Tab(text: AppStrings.all),
                ],
              ),
            ),
            Expanded(
              child: BlocConsumer<VacationApprovalsCubit, VacationApprovalsState>(
          listener: (context, state) {
            if (state case VacationApprovalsLoaded(:final message?)) {
              showAppSnackBar(context, message.text, type: message.type);
            }
          },
          builder: (context, state) => switch (state) {
            VacationApprovalsLoading() => const LoadingPlaceholder(),
            VacationApprovalsError(:final failure) => FailurePlaceholder(
              failure: failure,
              onRetry: () => context.read<VacationApprovalsCubit>().load(),
            ),
            VacationApprovalsLoaded(:final requests, :final reviewingId) =>
              TabBarView(
                children: [
                  _RequestsList(
                    requests: requests.pending,
                    reviewingId: reviewingId,
                    canReview: true,
                    emptyMessage: AppStrings.noPendingRequests,
                  ),
                  _RequestsList(
                    requests: requests.all,
                    reviewingId: reviewingId,
                    canReview: false,
                    emptyMessage: AppStrings.nothingHereYet,
                  ),
                ],
              ),
          },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RequestsList extends StatelessWidget {
  const _RequestsList({
    required this.requests,
    required this.reviewingId,
    required this.canReview,
    required this.emptyMessage,
  });

  final List<VacationRequestModel> requests;
  final int? reviewingId;
  final bool canReview;
  final String emptyMessage;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<VacationApprovalsCubit>();
    return RefreshIndicator(
      onRefresh: () => cubit.load(silent: true),
      child: requests.isEmpty
          ? EmptyPlaceholder(
              message: emptyMessage,
              icon: Icons.fact_check_outlined,
            )
          : ListView.separated(
              padding: EdgeInsets.all(16.r),
              itemCount: requests.length,
              separatorBuilder: (_, _) => SizedBox(height: 10.h),
              itemBuilder: (context, index) {
                final request = requests[index];
                final id = request.id;
                final reviewable =
                    canReview &&
                    id != null &&
                    request.requestStatus == RequestStatus.pending;
                return VacationRequestTile(
                  request: request,
                  showRequester: true,
                  isBusy: reviewingId != null && reviewingId == id,
                  actions: reviewable
                      ? ReviewActions(
                          onAccept: () => cubit.review(id: id, accept: true),
                          onReject: () => cubit.review(id: id, accept: false),
                        )
                      : null,
                );
              },
            ),
    );
  }
}
