import 'package:flowbase/exports.dart';

/// Employee feed from `GET /api/mobile/home`. Null blocks stay hidden.
class HomeFeedSection extends StatelessWidget {
  const HomeFeedSection({super.key});

  @override
  Widget build(BuildContext context) {
    final access = context.select((SessionCubit cubit) => cubit.state.access);
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) => switch (state) {
        HomeLoading() => const _HomeFeedShimmer(),
        HomeError(:final failure) => _HomeFeedError(failure: failure),
        HomeLoaded(:final data) => _HomeFeedContent(
          data: data,
          access: access,
        ),
      },
    );
  }
}

class _HomeFeedContent extends StatelessWidget {
  const _HomeFeedContent({required this.data, required this.access});

  final HomeDataModel data;
  final UserAccess access;

  @override
  Widget build(BuildContext context) {
    final personal = data.personal;
    if (personal == null) return const SizedBox.shrink();

    final children = <Widget>[
      if (personal.attendance != null &&
          access.hasFeature(AppFeature.attendance))
        HomeAttendanceCard(attendance: personal.attendance!),
      if (personal.leave != null && access.hasFeature(AppFeature.attendance))
        HomeLeaveCard(leave: personal.leave!),
      if (personal.payroll != null && access.hasFeature(AppFeature.salaries))
        HomePayrollCard(payroll: personal.payroll!),
      if (personal.salesTargets != null &&
          access.hasFeature(AppFeature.salesTargets))
        HomeSalesTargetsCard(targets: personal.salesTargets!),
    ];

    if (children.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < children.length; i++) ...[
          if (i > 0) SizedBox(height: 18.h),
          children[i],
        ],
      ],
    );
  }
}

class _HomeFeedError extends StatelessWidget {
  const _HomeFeedError({required this.failure});

  final Failure failure;

  @override
  Widget build(BuildContext context) {
    if (failure.isFeatureNotEnabled) return const SizedBox.shrink();
    final theme = Theme.of(context);
    return Container(
      decoration: AppDecorations.softCard(context),
      padding: EdgeInsets.all(14.r),
      child: Row(
        children: [
          Icon(Icons.cloud_off_rounded, color: theme.colorScheme.error),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.homeFeedLoadFailed,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  failure.message,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppDecorations.muted(context),
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () => context.read<HomeCubit>().getHome(),
            child: const Text(AppStrings.retry),
          ),
        ],
      ),
    );
  }
}

class _HomeFeedShimmer extends StatelessWidget {
  const _HomeFeedShimmer();

  @override
  Widget build(BuildContext context) {
    return AppShimmer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ShimmerBox(height: 100.h, radius: 16),
          SizedBox(height: 12.h),
          ShimmerBox(height: 120.h, radius: 20),
          SizedBox(height: 12.h),
          ShimmerBox(height: 110.h, radius: 20),
        ],
      ),
    );
  }
}
