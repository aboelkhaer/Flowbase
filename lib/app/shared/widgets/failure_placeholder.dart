import 'package:flowbase/exports.dart';

/// Error state for a screen. A module outside the tenant's plan gets a lock
/// message without a retry, since retrying can't succeed.
class FailurePlaceholder extends StatelessWidget {
  const FailurePlaceholder({super.key, required this.failure, this.onRetry});

  final Failure failure;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    if (failure.isFeatureNotEnabled) {
      return ErrorPlaceholder(
        message: failure.message,
        icon: Icons.lock_outline_rounded,
      );
    }
    return ErrorPlaceholder(
      message: failure.message,
      onRetry: onRetry,
      icon: failure.code == DataSource.noInternetConnection.code
          ? Icons.wifi_off_rounded
          : Icons.error_outline_rounded,
    );
  }
}
