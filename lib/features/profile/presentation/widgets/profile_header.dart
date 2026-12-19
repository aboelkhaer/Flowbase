import 'package:flowbase/exports.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key, required this.personalData});

  final ProfilePersonalDataModel? personalData;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final user = context.select((SessionCubit cubit) => cubit.state.user);
    final name = personalData?.name ?? user?.name ?? '';
    final subtitle = [
      personalData?.sectionName ?? user?.displaySection,
      user?.primaryRole,
    ].whereType<String>().join(' · ');
    return Column(
      children: [
        UserAvatar(
          name: name,
          imageUrl: personalData?.profileImage,
          size: 96.r,
        ),
        SizedBox(height: 16.h),
        Text(
          name,
          textAlign: TextAlign.center,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        if (subtitle.isNotEmpty) ...[
          SizedBox(height: 4.h),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
        if (user?.company?.name case final company?) ...[
          SizedBox(height: 8.h),
          Chip(
            avatar: const Icon(Icons.apartment_rounded, size: 18),
            label: Text(company),
            visualDensity: VisualDensity.compact,
          ),
        ],
      ],
    );
  }
}
