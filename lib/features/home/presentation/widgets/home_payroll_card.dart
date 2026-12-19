import 'package:flowbase/exports.dart';

class HomePayrollCard extends StatelessWidget {
  const HomePayrollCard({super.key, required this.payroll});

  final HomePayrollSnapshotModel payroll;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          AppStrings.salarySnapshot,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.2,
          ),
        ),
        SizedBox(height: 10.h),
        Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(20.r),
            onTap: () => Navigator.of(context).pushNamed(AppRoutes.wallet),
            child: Ink(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(
                  color: Color.lerp(
                    AppDecorations.border(context),
                    theme.colorScheme.primary,
                    isDark ? 0.3 : 0.18,
                  )!,
                ),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color.lerp(
                      theme.colorScheme.surface,
                      theme.colorScheme.primary,
                      isDark ? 0.2 : 0.1,
                    )!,
                    theme.colorScheme.surface,
                  ],
                ),
                boxShadow: AppDecorations.cardShadow(context),
              ),
              child: Padding(
                padding: EdgeInsets.all(16.r),
                child: Row(
                  children: [
                    AccentIconChip(
                      icon: Icons.account_balance_wallet_outlined,
                      size: 44,
                      iconSize: 22,
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppStrings.netSalary,
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: AppDecorations.muted(context),
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            AppFormatters.amount(payroll.netSalary),
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.6,
                              height: 1.1,
                            ),
                          ),
                          if (payroll.month case final month?) ...[
                            SizedBox(height: 4.h),
                            Text(
                              '${AppStrings.payrollMonth}: $month',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: AppDecorations.muted(context),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    Icon(
                      Icons.chevron_right_rounded,
                      color: AppDecorations.muted(context),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
