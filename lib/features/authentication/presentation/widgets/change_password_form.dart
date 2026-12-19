import 'package:flowbase/exports.dart';

class ChangePasswordForm extends StatefulWidget {
  const ChangePasswordForm({super.key});

  @override
  State<ChangePasswordForm> createState() => _ChangePasswordFormState();
}

class _ChangePasswordFormState extends State<ChangePasswordForm> {
  final _formKey = GlobalKey<FormState>();
  final _currentController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _currentController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    context.read<ChangePasswordCubit>().changePassword(
      currentPassword: _currentController.text,
      newPassword: _newController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            AppStrings.changePasswordSubtitle,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          SizedBox(height: 24.h),
          CustomTextFormField(
            controller: _currentController,
            label: AppStrings.currentPassword,
            prefixIcon: Icons.lock_outline_rounded,
            isPassword: true,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.password],
            validator: AppValidators.password,
          ),
          SizedBox(height: 16.h),
          CustomTextFormField(
            controller: _newController,
            label: AppStrings.newPassword,
            prefixIcon: Icons.lock_reset_rounded,
            isPassword: true,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.newPassword],
            validator: AppValidators.newPassword,
          ),
          SizedBox(height: 16.h),
          CustomTextFormField(
            controller: _confirmController,
            label: AppStrings.confirmNewPassword,
            prefixIcon: Icons.lock_reset_rounded,
            isPassword: true,
            textInputAction: TextInputAction.done,
            validator: AppValidators.confirmPassword(_newController),
            onFieldSubmitted: (_) => _submit(),
          ),
          SizedBox(height: 28.h),
          BlocSelector<ChangePasswordCubit, ActionState, bool>(
            selector: (state) => state is ActionInProgress,
            builder: (context, isLoading) => CustomElevatedButton(
              text: AppStrings.changePassword,
              isLoading: isLoading,
              onPressed: _submit,
            ),
          ),
        ],
      ),
    );
  }
}
