import 'package:flowbase/exports.dart';

part 'failure.freezed.dart';

/// Error returned by repositories.
///
/// [code] is the HTTP status code, or a negative local code from [DataSource].
@freezed
abstract class Failure with _$Failure {
  const factory Failure(int code, String message) = _Failure;
}
