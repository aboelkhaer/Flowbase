import 'package:flowbase/exports.dart';

class ComplaintsPage extends StatelessWidget {
  const ComplaintsPage({super.key});

  Future<void> _newComplaint(BuildContext context) async {
    final sent = await NewComplaintSheet.show(context);
    if (sent == true && context.mounted) {
      await context.read<ComplaintsCubit>().load(silent: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoaded = context.select(
      (ComplaintsCubit cubit) => cubit.state is ComplaintsLoaded,
    );
    return FeatureScaffold(
      title: AppStrings.complaints,
      subtitle: AppStrings.complaintsSubtitle,
      icon: Icons.support_agent_outlined,
      floatingActionButton: isLoaded
          ? FloatingActionButton.extended(
              onPressed: () => _newComplaint(context),
              icon: const Icon(Icons.add_rounded),
              label: const Text(AppStrings.newComplaint),
            )
          : null,
      body: BlocBuilder<ComplaintsCubit, ComplaintsState>(
        builder: (context, state) => switch (state) {
          ComplaintsLoading() => const LoadingPlaceholder(),
          ComplaintsError(:final failure) => FailurePlaceholder(
            failure: failure,
            onRetry: () => context.read<ComplaintsCubit>().load(),
          ),
          ComplaintsLoaded(:final complaints) => RefreshIndicator(
            onRefresh: () => context.read<ComplaintsCubit>().load(silent: true),
            child: complaints.isEmpty
                ? const EmptyPlaceholder(
                    message: AppStrings.noComplaints,
                    icon: Icons.support_agent_outlined,
                  )
                : ListView.separated(
                    padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 96.h),
                    itemCount: complaints.length,
                    separatorBuilder: (_, _) => SizedBox(height: 10.h),
                    itemBuilder: (context, index) =>
                        ComplaintTile(complaint: complaints[index]),
                  ),
          ),
        },
      ),
    );
  }
}
