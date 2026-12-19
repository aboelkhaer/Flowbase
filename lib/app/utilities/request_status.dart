import 'package:flowbase/exports.dart';

/// Review status shared by leave requests and complaints.
enum RequestStatus {
  pending('Pending', AppStrings.pending, AppColors.warning),
  accepted('Accepted', 'Accepted', AppColors.success),
  rejected('Not Accept', 'Rejected', AppColors.error),
  other('', '', Colors.blueGrey);

  const RequestStatus(this.apiValue, this.label, this.color);

  /// The value the backend sends and expects.
  final String apiValue;
  final String label;
  final Color color;

  static RequestStatus fromApi(String? value) =>
      switch (value?.trim().toLowerCase()) {
        null || '' || 'pending' => pending,
        'accepted' || 'approved' => accepted,
        'not accept' || 'rejected' || 'refused' => rejected,
        _ => other,
      };
}
