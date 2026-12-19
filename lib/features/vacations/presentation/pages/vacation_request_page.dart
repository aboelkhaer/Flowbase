import 'package:flowbase/exports.dart';

/// The leave/permission form. Pops with true once the request is sent.
class VacationRequestPage extends StatelessWidget {
  const VacationRequestPage({super.key, required this.types});

  final List<VacationTypeModel> types;

  @override
  Widget build(BuildContext context) {
    return BlocListener<VacationRequestCubit, ActionState>(
      listener: (context, state) {
        switch (state) {
          case ActionSucceeded(:final message):
            showAppSnackBar(context, message, type: SnackBarType.success);
            Navigator.of(context).pop(true);
          case ActionFailed(:final message):
            showAppSnackBar(context, message, type: SnackBarType.error);
          default:
            break;
        }
      },
      child: FeatureScaffold(
        title: AppStrings.newRequest,
        icon: Icons.add_rounded,
        body: VacationRequestForm(types: types),
      ),
    );
  }
}
