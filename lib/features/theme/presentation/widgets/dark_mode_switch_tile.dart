import 'package:flowbase/exports.dart';

class DarkModeSwitchTile extends StatelessWidget {
  const DarkModeSwitchTile({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = context.select(
      (ThemeCubit cubit) => cubit.state.isDarkMode,
    );
    return SwitchListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 2.h),
      secondary: AccentIconChip(icon: Icons.dark_mode_outlined),
      title: const Text(AppStrings.darkMode),
      value: isDarkMode,
      onChanged: context.read<ThemeCubit>().changeTheme,
    );
  }
}
