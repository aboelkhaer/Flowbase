import 'package:flowbase/exports.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Future<void> _openEdit(BuildContext context) async {
    final updated = await Navigator.of(
      context,
    ).pushNamed<bool>(AppRoutes.editProfile);
    if (updated == true && context.mounted) {
      await context.read<ProfileCubit>().getProfile(silent: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FeatureScaffold(
      title: AppStrings.myProfile,
      icon: Icons.person_outline_rounded,
      trailing: IconButton(
        tooltip: AppStrings.editProfile,
        icon: const Icon(Icons.edit_outlined, color: Colors.white),
        onPressed: () => _openEdit(context),
      ),
      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) => switch (state) {
          ProfileLoading() => const LoadingPlaceholder(),
          ProfileError(:final failure) => FailurePlaceholder(
            failure: failure,
            onRetry: () => context.read<ProfileCubit>().getProfile(),
          ),
          ProfileLoaded(:final profile) => RefreshIndicator(
            onRefresh: () =>
                context.read<ProfileCubit>().getProfile(silent: true),
            child: ListView(
              padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
              children: [
                ProfileHeader(personalData: profile.personalData),
                SizedBox(height: 24.h),
                ProfileSections(profile: profile),
                SizedBox(height: 16.h),
                AppSectionCard(
                  title: AppStrings.account,
                  children: [
                    AppNavTile(
                      title: AppStrings.changePassword,
                      icon: Icons.lock_reset_rounded,
                      onTap: () => Navigator.of(
                        context,
                      ).pushNamed(AppRoutes.changePassword),
                    ),
                  ],
                ),
              ],
            ),
          ),
        },
      ),
    );
  }
}
