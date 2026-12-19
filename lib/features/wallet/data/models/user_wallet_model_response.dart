import 'package:flowbase/exports.dart';

part 'user_wallet_model_response.freezed.dart';
part 'user_wallet_model_response.g.dart';

/// `/user-wallet`: balance summary and this month's totals.
@freezed
abstract class UserWalletModelResponse with _$UserWalletModelResponse {
  const factory UserWalletModelResponse({
    WalletSummaryModel? wallet,
    WalletMonthModel? thisMonth,
  }) = _UserWalletModelResponse;

  factory UserWalletModelResponse.fromJson(Map<String, dynamic> json) =>
      _$UserWalletModelResponseFromJson(unwrapData(json));
}

@freezed
abstract class WalletSummaryModel with _$WalletSummaryModel {
  const factory WalletSummaryModel({
    @AsString() String? availableBalance,
    @AsString() String? salary,
    @AsString() String? overTime,

    /// Bonus; the backend names it `bounce`.
    @AsString() String? bounce,
    @AsString() String? totalDeduction,
    @AsString() String? createdAt,
  }) = _WalletSummaryModel;

  factory WalletSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$WalletSummaryModelFromJson(json);
}

@freezed
abstract class WalletMonthModel with _$WalletMonthModel {
  const factory WalletMonthModel({
    @AsString() String? totalEarnings,
    @AsString() String? totalDeduction,
    @AsString() String? overTimeHours,
    @AsString() String? payroleDate,
    @AsString() String? createdAt,
  }) = _WalletMonthModel;

  factory WalletMonthModel.fromJson(Map<String, dynamic> json) =>
      _$WalletMonthModelFromJson(json);
}
