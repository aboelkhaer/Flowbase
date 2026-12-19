import 'package:flowbase/exports.dart';

/// Manager review of complaints, suggestions and meeting requests.
class ComplaintsReviewPage extends StatelessWidget {
  const ComplaintsReviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: FeatureScaffold(
        title: AppStrings.complaintsReview,
        subtitle: AppStrings.complaintsReviewSubtitle,
        icon: Icons.rate_review_outlined,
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
              child: BlocBuilder<ComplaintsReviewCubit, ComplaintsReviewState>(
                builder: (context, state) => switch (state) {
                  ComplaintsReviewLoading() => const LoadingPlaceholder(),
                  ComplaintsReviewError(:final failure) => FailurePlaceholder(
                    failure: failure,
                    onRetry: () => context.read<ComplaintsReviewCubit>().load(),
                  ),
                  ComplaintsReviewLoaded(:final complaints) => TabBarView(
                    children: [
                      _ReviewList(
                        complaints: complaints.pending,
                        canRespond: true,
                      ),
                      _ReviewList(
                        complaints: complaints.all,
                        canRespond: false,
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

class _ReviewList extends StatelessWidget {
  const _ReviewList({required this.complaints, required this.canRespond});

  final List<ComplaintModel> complaints;
  final bool canRespond;

  Future<void> _respond(BuildContext context, ComplaintModel complaint) async {
    final sent = await RespondToComplaintSheet.show(
      context,
      complaint: complaint,
    );
    if (sent == true && context.mounted) {
      await context.read<ComplaintsReviewCubit>().load(silent: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () => context.read<ComplaintsReviewCubit>().load(silent: true),
      child: complaints.isEmpty
          ? EmptyPlaceholder(
              message: canRespond
                  ? AppStrings.noComplaintsToReview
                  : AppStrings.nothingHereYet,
              icon: Icons.rate_review_outlined,
            )
          : ListView.separated(
              padding: EdgeInsets.all(16.r),
              itemCount: complaints.length,
              separatorBuilder: (_, _) => SizedBox(height: 10.h),
              itemBuilder: (context, index) {
                final complaint = complaints[index];
                final respondable =
                    canRespond &&
                    complaint.id != null &&
                    complaint.requestStatus == RequestStatus.pending;
                return ComplaintTile(
                  complaint: complaint,
                  showRequester: true,
                  onRespond: respondable
                      ? () => _respond(context, complaint)
                      : null,
                );
              },
            ),
    );
  }
}
