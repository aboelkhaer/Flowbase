import 'package:flowbase/exports.dart';

part 'complaint_model.freezed.dart';
part 'complaint_model.g.dart';

/// `type` values the backend accepts. "Meet Manger" is spelled as the
/// backend expects it.
enum ComplaintType {
  complaint('complaint', AppStrings.complaint, Icons.report_outlined),
  suggestion('suggestion', AppStrings.suggestion, Icons.lightbulb_outline),
  meetManager('Meet Manger', AppStrings.meetManager, Icons.groups_outlined);

  const ComplaintType(this.apiValue, this.label, this.icon);

  final String apiValue;
  final String label;
  final IconData icon;

  static ComplaintType? fromApi(String? value) {
    final normalized = value?.trim().toLowerCase();
    for (final type in values) {
      if (type.apiValue.toLowerCase() == normalized) return type;
    }
    return null;
  }
}

@freezed
abstract class ComplaintModel with _$ComplaintModel {
  const factory ComplaintModel({
    @AsInt() int? id,
    @AsString() String? userName,
    @AsString() String? section,
    @AsString() String? role,
    @AsString() String? type,
    @AsString() String? userNote,
    @AsString() String? adminNote,
    @AsString() String? managerNote,
    @AsString() String? status,

    /// When the manager will meet the employee, for "Meet Manger" requests.
    @AsString() String? managerTime,
    @AsString() String? createdAt,
  }) = _ComplaintModel;

  const ComplaintModel._();

  factory ComplaintModel.fromJson(Map<String, dynamic> json) =>
      _$ComplaintModelFromJson(json);

  ComplaintType? get complaintType => ComplaintType.fromApi(type);

  RequestStatus get requestStatus => RequestStatus.fromApi(status);

  String? get reply => adminNote ?? managerNote;
}
