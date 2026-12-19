import 'package:flowbase/exports.dart';

class FitExpertSyncPage extends StatelessWidget {
  const FitExpertSyncPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return FeatureScaffold(
      title: AppStrings.fitExpertSync,
      subtitle: AppStrings.fitExpertSyncSubtitle,
      icon: Icons.sync_rounded,
      body: BlocBuilder<FitExpertSyncCubit, FitExpertSyncState>(
        builder: (context, state) {
          if (state case FitExpertSyncFailed(:final failure)
              when failure.isFeatureNotEnabled) {
            return FailurePlaceholder(failure: failure);
          }
          return ListView(
            padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 28.h),
            children: [
              DecoratedBox(
                decoration: AppDecorations.softCard(context),
                child: Padding(
                  padding: EdgeInsets.all(20.r),
                  child: Column(
                    children: [
                      AccentIconChip(
                        icon: Icons.cloud_sync_rounded,
                        size: 64,
                        iconSize: 32,
                      ),
                      SizedBox(height: 14.h),
                      Text(
                        AppStrings.syncProgramsDescription,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: AppDecorations.muted(context),
                        ),
                      ),
                      SizedBox(height: 20.h),
                      CustomElevatedButton(
                        text: AppStrings.syncPrograms,
                        icon: Icons.sync_rounded,
                        isLoading: state is FitExpertSyncing,
                        onPressed: context.read<FitExpertSyncCubit>().sync,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              switch (state) {
                FitExpertSynced(:final result, :final syncedAt) => SectionCard(
                  title: result.message ?? AppStrings.syncCompleted,
                  icon: Icons.check_circle_outline_rounded,
                  children: [
                    InfoRow(
                      label: AppStrings.recordsInserted,
                      value: '${result.recordsInserted ?? 0}',
                    ),
                    InfoRow(
                      label: AppStrings.recordsSkipped,
                      value: '${result.recordsSkipped ?? 0}',
                    ),
                    InfoRow(
                      label: AppStrings.lastSync,
                      value: AppFormatters.dateTime(
                        AppFormatters.apiDateTime(syncedAt),
                      ),
                    ),
                  ],
                ),
                FitExpertSyncFailed(:final failure) => Text(
                  failure.message,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppColors.error,
                  ),
                ),
                _ => const SizedBox.shrink(),
              },
            ],
          );
        },
      ),
    );
  }
}
