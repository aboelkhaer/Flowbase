import 'package:flowbase/exports.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size});

  final double? size;

  @override
  Widget build(BuildContext context) {
    final dimension = size ?? 88.r;
    return Image.asset(
      AppImages.logo,
      width: dimension,
      height: dimension,
      semanticLabel: AppStrings.appName,
    );
  }
}
