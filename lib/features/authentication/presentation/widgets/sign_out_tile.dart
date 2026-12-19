import 'package:flowbase/exports.dart';

/// Sign-out entry with confirmation. The app returns to the sign-in screen
/// when [SessionCubit] reports the session has ended.
class SignOutTile extends StatelessWidget {
  const SignOutTile({super.key});

  @override
  Widget build(BuildContext context) {
    final errorColor = Theme.of(context).colorScheme.error;
    return BlocSelector<SessionCubit, SessionState, bool>(
      selector: (state) => state.isSigningOut,
      builder: (context, isSigningOut) => Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isSigningOut ? null : () => _confirmSignOut(context),
          borderRadius: AppDecorations.cardBorderRadius,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
            child: Row(
              children: [
                AccentIconChip(
                  icon: Icons.logout_rounded,
                  color: errorColor,
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    AppStrings.signOut,
                    style: TextStyle(
                      color: errorColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (isSigningOut)
                  SizedBox.square(
                    dimension: 18.r,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: errorColor,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _confirmSignOut(BuildContext context) async {
    final confirmed = await showConfirmationDialog(
      context,
      title: AppStrings.signOut,
      message: AppStrings.signOutConfirmation,
      confirmLabel: AppStrings.signOut,
      isDestructive: true,
    );
    if (confirmed && context.mounted) {
      await context.read<SessionCubit>().signOut();
    }
  }
}
