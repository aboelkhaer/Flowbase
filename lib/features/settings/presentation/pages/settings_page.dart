import 'package:flowbase/exports.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return FeatureScaffold(
      title: AppStrings.settings,
      subtitle: AppStrings.settingsSubtitle,
      icon: Icons.settings_outlined,
      body: ListView(
        padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 32.h),
        children: [
          AppSectionCard(
            title: AppStrings.appearance,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: const DarkModeSwitchTile(),
              ),
            ],
          ),
          SizedBox(height: 22.h),
          AppSectionCard(
            title: AppStrings.account,
            children: [
              AppNavTile(
                title: AppStrings.changePassword,
                subtitle: AppStrings.changePasswordSubtitle,
                icon: Icons.lock_reset_rounded,
                accent: AppColors.primary,
                onTap: () => Navigator.of(
                  context,
                ).pushNamed(AppRoutes.changePassword),
              ),
              const SignOutTile(),
            ],
          ),
        ],
      ),
    );
  }
}
