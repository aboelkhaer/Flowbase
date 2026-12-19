import 'package:flowbase/exports.dart';

/// Per-day salary, bonus and deduction for the month.
class WalletDaysSection extends StatelessWidget {
  const WalletDaysSection({super.key, required this.days});

  final List<WalletDayModel> days;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SectionCard(
      title: AppStrings.dailyBreakdown,
      icon: Icons.receipt_long_outlined,
      children: [
        if (days.isEmpty)
          Padding(
            padding: EdgeInsets.symmetric(vertical: 12.h),
            child: Text(
              AppStrings.noWalletDays,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        for (final (index, day) in days.indexed) ...[
          if (index > 0) const Divider(),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 8.h),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppFormatters.dayDate(day.date),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        [
                          if (_isNonZero(day.bonus))
                            '+${AppFormatters.amount(day.bonus)} '
                                '${AppStrings.bonus.toLowerCase()}',
                          if (_isNonZero(day.deduction))
                            '−${AppFormatters.amount(day.deduction)} '
                                '${AppStrings.deduction.toLowerCase()}',
                        ].join('  '),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  AppFormatters.amount(day.salaryOfDay),
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  static bool _isNonZero(String? value) {
    final number = double.tryParse((value ?? '').replaceAll(',', ''));
    return number != null && number != 0;
  }
}
