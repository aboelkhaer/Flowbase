import 'package:flowbase/exports.dart';

class EditProfilePage extends StatelessWidget {
  const EditProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return FeatureScaffold(
      title: AppStrings.editProfile,
      icon: Icons.edit_outlined,
      body: BlocConsumer<EditProfileCubit, EditProfileState>(
        listener: (context, state) {
          switch (state) {
            case EditProfileSaved(:final message):
              showAppSnackBar(context, message, type: SnackBarType.success);
              Navigator.of(context).pop(true);
            case EditProfileEditing(:final saveError?):
              showAppSnackBar(context, saveError, type: SnackBarType.error);
            default:
              break;
          }
        },
        buildWhen: (previous, current) => current is! EditProfileSaved,
        builder: (context, state) => switch (state) {
          EditProfileLoading() || EditProfileSaved() =>
            const LoadingPlaceholder(),
          EditProfileLoadFailed(:final failure) => FailurePlaceholder(
            failure: failure,
            onRetry: () => context.read<EditProfileCubit>().load(),
          ),
          EditProfileEditing(:final information, :final isSaving) =>
            EditProfileForm(information: information, isSaving: isSaving),
        },
      ),
    );
  }
}
