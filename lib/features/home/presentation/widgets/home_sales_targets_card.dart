import 'package:flowbase/exports.dart';

class HomeSalesTargetsCard extends StatelessWidget {
  const HomeSalesTargetsCard({super.key, required this.targets});

  final HomeSalesTargetsSnapshotModel targets;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          AppStrings.salesTargets,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.2,
          ),
        ),
        SizedBox(height: 10.h),
        Container(
          decoration: AppDecorations.softCard(context),
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 14.h),
          child: Row(
            children: [
              Expanded(
                child: _Metric(
                  label: AppStrings.salesAssigned,
                  value: '${targets.assigned ?? 0}',
                ),
              ),
              Expanded(
                child: _Metric(
                  label: AppStrings.salesCurrent,
                  value: '${targets.current ?? 0}',
                ),
              ),
              Expanded(
                child: _Metric(
                  label: AppStrings.salesMet,
                  value: '${targets.met ?? 0}',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Text(
          value,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
          ),
        ),
        SizedBox(height: 2.h),
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: AppDecorations.muted(context),
          ),
        ),
      ],
    );
  }
}
