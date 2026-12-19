import 'package:flowbase/exports.dart';

/// Centered progress indicator with an optional caption.
class LoadingPlaceholder extends StatelessWidget {
  const LoadingPlaceholder({super.key, this.message});

  final String? message;

  @override
  Widget build(BuildContext context) {
    final caption = message;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(),
          if (caption != null) ...[
            SizedBox(height: 16.h),
            Text(
              caption,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ],
      ),
    );
  }
}
