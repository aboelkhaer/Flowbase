import 'package:flowbase/exports.dart';

part 'wallet_days_model_response.freezed.dart';
part 'wallet_days_model_response.g.dart';

// TODO: Confirm the `/wallet` payload with the backend. The guide only names
// the per-day fields (`salary_of_day`, `bonus`, `deduction`), so the days
// are read from `data`, `data.days`, `days` or `details`.
Map<String, dynamic> _normalizeWallet(Map<String, dynamic> json) {
  final data = json['data'];
  final container = data is Map<String, dynamic> ? {...json, ...data} : json;
  final days = data is List
      ? data
      : container['days'] ?? container['details'] ?? container['wallet'];
  return {
    'balance':
        container['balance'] ??
        container['month_balance'] ??
        container['total_balance'],
    'days': days is List ? days : const <Object?>[],
  };
}

Object? _readDate(Map<dynamic, dynamic> json, String key) =>
    json['date'] ?? json['day'] ?? json['created_at'];

/// `/wallet`: this month's balance and one row per day.
@freezed
abstract class WalletDaysModelResponse with _$WalletDaysModelResponse {
  const factory WalletDaysModelResponse({
    @AsString() String? balance,
    @Default(<WalletDayModel>[]) List<WalletDayModel> days,
  }) = _WalletDaysModelResponse;

  factory WalletDaysModelResponse.fromJson(Map<String, dynamic> json) =>
      _$WalletDaysModelResponseFromJson(_normalizeWallet(json));
}

@freezed
abstract class WalletDayModel with _$WalletDayModel {
  const factory WalletDayModel({
    @JsonKey(readValue: _readDate) @AsString() String? date,
    @AsString() String? salaryOfDay,
    @AsString() String? bonus,
    @AsString() String? deduction,
  }) = _WalletDayModel;

  factory WalletDayModel.fromJson(Map<String, dynamic> json) =>
      _$WalletDayModelFromJson(json);
}
