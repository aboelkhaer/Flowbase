import 'package:flowbase/exports.dart';

/// One card per profile block. Blocks the backend sends as null (module not
/// in the plan) are skipped, as are rows without a value.
class ProfileSections extends StatelessWidget {
  const ProfileSections({super.key, required this.profile});

  final UserProfileModelResponse profile;

  @override
  Widget build(BuildContext context) {
    final user = context.select((SessionCubit cubit) => cubit.state.user);
    final personal = profile.personalData;
    final wallet = profile.wallet;
    final attendance = profile.attendance;
    final vacations = profile.vacations;
    final errors = profile.errors;
    final percentage = profile.percentage;
    final team = profile.teamPerformance;

    final cards = <Widget>[
      SectionCard(
        title: AppStrings.personalInformation,
        icon: Icons.badge_outlined,
        children: [
          InfoRow(label: AppStrings.email, value: personal?.email ?? user?.email),
          InfoRow(label: AppStrings.phone, value: personal?.phone ?? user?.phone),
          InfoRow(
            label: AppStrings.joinDate,
            value: AppFormatters.date(personal?.joinDate),
          ),
          if (personal?.birthdayDate != null)
            InfoRow(
              label: AppStrings.birthday,
              value: AppFormatters.date(personal?.birthdayDate),
            ),
          if (personal?.site != null)
            InfoRow(label: AppStrings.site, value: _capitalize(personal?.site)),
          if (user?.manager?.name != null)
            InfoRow(label: AppStrings.manager, value: user?.manager?.name),
        ],
      ),
      if (wallet != null)
        SectionCard(
          title: AppStrings.salaryOverview,
          icon: Icons.account_balance_wallet_outlined,
          children: [
            InfoRow(
              label: AppStrings.salary,
              value: AppFormatters.amount(wallet.salary),
            ),
            InfoRow(
              label: AppStrings.netSalary,
              value: AppFormatters.amount(wallet.netSalary),
            ),
            InfoRow(
              label: AppStrings.bonus,
              value: AppFormatters.amount(wallet.bonus),
            ),
            InfoRow(
              label: AppStrings.deduction,
              value: AppFormatters.amount(wallet.deduction),
            ),
          ],
        ),
      if (attendance != null)
        SectionCard(
          title: AppStrings.attendanceOverview,
          icon: Icons.event_available_outlined,
          children: [
            InfoRow(
              label: AppStrings.totalAttendTime,
              value: attendance.totalAttendTime,
            ),
            InfoRow(label: AppStrings.totalDelay, value: attendance.totalDelay),
          ],
        ),
      if (vacations != null)
        SectionCard(
          title: AppStrings.leaveOverview,
          icon: Icons.beach_access_outlined,
          children: [
            InfoRow(
              label: AppStrings.vacationsTaken,
              value: vacations.vacationCount,
            ),
            InfoRow(
              label: AppStrings.permissionsTaken,
              value: vacations.permissionCount,
            ),
            InfoRow(
              label: AppStrings.pendingRequests,
              value: vacations.pendingCount,
            ),
          ],
        ),
      if (errors != null)
        SectionCard(
          title: AppStrings.errorsOverview,
          icon: Icons.report_gmailerrorred_outlined,
          children: [
            InfoRow(label: AppStrings.errorCount, value: errors.errorCount),
          ],
        ),
      if (percentage != null)
        SectionCard(
          title: AppStrings.performance,
          icon: Icons.insights_rounded,
          children: [
            for (final (label, value, isPercent) in [
              (AppStrings.finalPercentage, percentage.finalPercentage, true),
              (AppStrings.finalGrade, percentage.finalGrade, false),
              (AppStrings.managerEvaluation, percentage.mangerEvaluation, true),
              (AppStrings.attendanceRate, percentage.attend, true),
              (AppStrings.productivity, percentage.productivity, true),
              (AppStrings.errorsRate, percentage.errors, true),
            ])
              if (value != null)
                InfoRow(
                  label: label,
                  value: isPercent ? AppFormatters.percent(value) : value,
                ),
          ],
        ),
      if (team != null)
        SectionCard(
          title: AppStrings.teamPerformance,
          icon: Icons.groups_outlined,
          children: [
            InfoRow(label: AppStrings.myPoints, value: team.myPoints),
            InfoRow(
              label: AppStrings.sectionRank,
              value: team.mySectionRank == null
                  ? null
                  : [
                      team.mySectionRank,
                      team.sectionTotalRanked,
                    ].whereType<String>().join(' / '),
            ),
          ],
        ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final card in cards) ...[card, SizedBox(height: 12.h)],
      ],
    );
  }

  static String? _capitalize(String? value) => value == null || value.isEmpty
      ? value
      : '${value[0].toUpperCase()}${value.substring(1)}';
}
