import 'package:flowbase/exports.dart';

class SignInForm extends StatefulWidget {
  const SignInForm({super.key});

  @override
  State<SignInForm> createState() => _SignInFormState();
}

class _SignInFormState extends State<SignInForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    context.read<AuthCubit>().signIn(
      email: _emailController.text,
      password: _passwordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final border = theme.brightness == Brightness.dark
        ? AppColors.darkBorder
        : AppColors.lightBorder;

    return AutofillGroup(
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              AppStrings.signIn,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                letterSpacing: -0.3,
              ),
            ),
            SizedBox(height: 28.h),
            CustomTextFormField(
              controller: _emailController,
              label: AppStrings.email,
              hint: AppStrings.emailHint,
              prefixIcon: Icons.mail_outline_rounded,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.email],
              validator: AppValidators.email,
            ),
            SizedBox(height: 16.h),
            CustomTextFormField(
              controller: _passwordController,
              label: AppStrings.password,
              hint: AppStrings.passwordHint,
              prefixIcon: Icons.lock_outline_rounded,
              isPassword: true,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.password],
              validator: AppValidators.password,
              onFieldSubmitted: (_) => _submit(),
            ),
            SizedBox(height: 28.h),
            BlocSelector<AuthCubit, AuthState, bool>(
              selector: (state) => state is AuthLoading,
              builder: (context, isLoading) => CustomElevatedButton(
                text: AppStrings.signIn,
                icon: Icons.login_rounded,
                isLoading: isLoading,
                onPressed: _submit,
              ),
            ),
            SizedBox(height: 20.h),
            Row(
              children: [
                Expanded(child: Divider(color: border)),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  child: Icon(
                    Icons.verified_user_outlined,
                    size: 16.r,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                Expanded(child: Divider(color: border)),
              ],
            ),
            SizedBox(height: 14.h),
            Text(
              AppStrings.signInSecureNote,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
