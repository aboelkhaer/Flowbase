import 'package:flowbase/exports.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<void> _refresh(BuildContext context) {
    final access = context.read<SessionCubit>().state.access;
    return Future.wait([
      context.read<HomeCubit>().getHome(silent: true),
      context.read<SessionCubit>().refresh(),
      if (access.hasFeature(AppFeature.attendance))
        context.read<PunchCubit>().load(silent: true),
    ]);
  }

  Future<void> _openNotifications(BuildContext context) async {
    await Navigator.of(context).pushNamed(AppRoutes.notifications);
    if (context.mounted) await context.read<HomeCubit>().getHome(silent: true);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<HomeCubit, HomeState>(
      listener: (context, state) {
        if (state case HomeLoaded(data: HomeDataModel(:final features?))) {
          context.read<SessionCubit>().syncFeatures(features);
        }
      },
      child: ColoredBox(
        color: Colors.transparent,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: AppDecorations.brandHeroGradient(context, subtle: true),
          ),
          child: SafeArea(
            bottom: false,
            child: RefreshIndicator(
              color: Theme.of(context).colorScheme.primary,
              onRefresh: () => _refresh(context),
              child: ListView(
                padding: EdgeInsets.fromLTRB(
                  16.w,
                  10.h,
                  16.w,
                  // Clear the floating bottom dock so the last feed card stays visible.
                  MediaQuery.paddingOf(context).bottom + 16.h,
                ),
                children: [
                  HomeHeader(
                    onOpenNotifications: () => _openNotifications(context),
                  ),
                  SizedBox(height: 18.h),
                  const HomeFeedSection(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
