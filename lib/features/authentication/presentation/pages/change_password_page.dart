import 'package:flowbase/exports.dart';

class ChangePasswordPage extends StatelessWidget {
  const ChangePasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ChangePasswordCubit, ActionState>(
      listener: (context, state) {
        switch (state) {
          case ActionSucceeded(:final message):
            showAppSnackBar(context, message, type: SnackBarType.success);
            Navigator.of(context).pop();
          case ActionFailed(:final message):
            showAppSnackBar(context, message, type: SnackBarType.error);
          default:
            break;
        }
      },
      child: FeatureScaffold(
        title: AppStrings.changePassword,
        subtitle: AppStrings.changePasswordSubtitle,
        icon: Icons.lock_reset_rounded,
        body: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 28.h),
          child: DecoratedBox(
            decoration: AppDecorations.softCard(context),
            child: Padding(
              padding: EdgeInsets.all(16.r),
              child: const ChangePasswordForm(),
            ),
          ),
        ),
      ),
    );
  }
}
