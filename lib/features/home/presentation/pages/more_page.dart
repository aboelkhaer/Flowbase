import 'package:flowbase/exports.dart';

/// Full-screen module directory for the More tab (replaces the tools sheet).
class MorePage extends StatelessWidget {
  const MorePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final access = context.select((SessionCubit cubit) => cubit.state.access);
    final sections = AppModules.visibleSections(access);

    return FeatureScaffold(
      title: AppStrings.navMore,
      subtitle: AppStrings.allToolsSubtitle,
      icon: Icons.apps_rounded,
      showBack: false,
      body: ListView(
        padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
        children: [
          AppSectionCard(
            title: AppStrings.account,
            children: [
              HomeMenuTile(
                icon: Icons.person_outline_rounded,
                title: AppStrings.profile,
                subtitle: AppStrings.myProfile,
                onTap: () => Navigator.of(context).pushNamed(AppRoutes.profile),
              ),
              HomeMenuTile(
                icon: Icons.notifications_none_rounded,
                title: AppStrings.notifications,
                subtitle: AppStrings.notifications,
                onTap: () =>
                    Navigator.of(context).pushNamed(AppRoutes.notifications),
              ),
              HomeMenuTile(
                icon: Icons.settings_outlined,
                title: AppStrings.settings,
                subtitle: AppStrings.settingsSubtitle,
                onTap: () =>
                    Navigator.of(context).pushNamed(AppRoutes.settings),
              ),
            ],
          ),
          SizedBox(height: 14.h),
          if (sections.isEmpty)
            DecoratedBox(
              decoration: AppDecorations.softCard(context),
              child: Padding(
                padding: EdgeInsets.all(16.r),
                child: Text(
                  AppStrings.noModules,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppDecorations.muted(context),
                  ),
                ),
              ),
            )
          else
            for (var i = 0; i < sections.length; i++) ...[
              if (i > 0) SizedBox(height: 14.h),
              AppSectionCard(
                title: sections[i].$1.title,
                children: [
                  for (final module in sections[i].$2)
                    HomeMenuTile(
                      icon: module.icon,
                      title: module.title,
                      subtitle: module.subtitle,
                      onTap: () =>
                          Navigator.of(context).pushNamed(module.route),
                    ),
                ],
              ),
            ],
        ],
      ),
    );
  }
}
