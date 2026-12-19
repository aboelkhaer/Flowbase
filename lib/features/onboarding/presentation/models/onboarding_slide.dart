import 'package:flowbase/exports.dart';

/// One page of the product tour.
class OnboardingSlide {
  const OnboardingSlide({
    required this.title,
    required this.body,
    required this.icon,
    required this.accent,
    required this.secondaryIcon,
  });

  final String title;
  final String body;
  final IconData icon;
  final Color accent;
  final IconData secondaryIcon;

  static const List<OnboardingSlide> pages = [
    OnboardingSlide(
      title: AppStrings.onboardingAttendanceTitle,
      body: AppStrings.onboardingAttendanceBody,
      icon: Icons.fingerprint_rounded,
      accent: AppColors.primary,
      secondaryIcon: Icons.schedule_rounded,
    ),
    OnboardingSlide(
      title: AppStrings.onboardingHrTitle,
      body: AppStrings.onboardingHrBody,
      icon: Icons.account_balance_wallet_outlined,
      accent: AppColors.secondary,
      secondaryIcon: Icons.beach_access_rounded,
    ),
    OnboardingSlide(
      title: AppStrings.onboardingTeamTitle,
      body: AppStrings.onboardingTeamBody,
      icon: Icons.task_alt_rounded,
      accent: AppColors.primaryLight,
      secondaryIcon: Icons.notifications_active_outlined,
    ),
  ];
}
