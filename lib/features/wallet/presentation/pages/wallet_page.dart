import 'package:flowbase/exports.dart';

class WalletPage extends StatelessWidget {
  const WalletPage({super.key, this.showBack = true});

  final bool showBack;

  @override
  Widget build(BuildContext context) {
    return FeatureScaffold(
      title: AppStrings.wallet,
      subtitle: AppStrings.walletSubtitle,
      icon: Icons.account_balance_wallet_outlined,
      showBack: showBack,
      body: BlocBuilder<WalletCubit, WalletState>(
        builder: (context, state) => switch (state) {
          WalletLoading() => const LoadingPlaceholder(),
          WalletError(:final failure) => FailurePlaceholder(
            failure: failure,
            onRetry: () => context.read<WalletCubit>().load(),
          ),
          WalletLoaded(:final summary, :final days) => RefreshIndicator(
            onRefresh: () => context.read<WalletCubit>().load(silent: true),
            child: ListView(
              padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 16.h),
              children: [
                WalletBalanceCard(summary: summary),
                SizedBox(height: 16.h),
                if (summary.thisMonth case final month?) ...[
                  SectionCard(
                    title: AppStrings.thisMonth,
                    icon: Icons.calendar_month_outlined,
                    children: [
                      InfoRow(
                        label: AppStrings.totalEarnings,
                        value: AppFormatters.amount(month.totalEarnings),
                      ),
                      InfoRow(
                        label: AppStrings.totalDeduction,
                        value: AppFormatters.amount(month.totalDeduction),
                      ),
                      InfoRow(
                        label: AppStrings.overtimeHours,
                        value: month.overTimeHours,
                      ),
                      InfoRow(
                        label: AppStrings.payrollDate,
                        value: AppFormatters.date(month.payroleDate),
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                ],
                if (days != null) WalletDaysSection(days: days.days),
              ],
            ),
          ),
        },
      ),
    );
  }
}
