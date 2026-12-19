import 'package:flowbase/exports.dart';

class WalletBalanceCard extends StatelessWidget {
  const WalletBalanceCard({super.key, required this.summary});

  final UserWalletModelResponse summary;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final wallet = summary.wallet;
    final figures = [
      (AppStrings.salary, wallet?.salary),
      (AppStrings.bonus, wallet?.bounce),
      (AppStrings.overtimePay, wallet?.overTime),
      (AppStrings.deduction, wallet?.totalDeduction),
    ];
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        borderRadius: AppDecorations.cardBorderRadius,
        gradient: const LinearGradient(
          colors: AppColors.brandMarkGradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.28),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.availableBalance,
            style: textTheme.bodyMedium?.copyWith(color: Colors.white70),
          ),
          SizedBox(height: 4.h),
          Text(
            AppFormatters.amount(wallet?.availableBalance),
            style: textTheme.headlineMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 16.h),
          Wrap(
            spacing: 20.w,
            runSpacing: 12.h,
            children: [
              for (final (label, value) in figures)
                if (value != null)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: textTheme.bodySmall?.copyWith(
                          color: Colors.white70,
                        ),
                      ),
                      Text(
                        AppFormatters.amount(value),
                        style: textTheme.titleSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
            ],
          ),
        ],
      ),
    );
  }
}
