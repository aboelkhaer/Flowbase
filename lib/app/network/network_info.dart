import 'package:internet_connection_checker/internet_connection_checker.dart';

abstract class NetworkInfo {
  Future<bool> get isConnected;
}

class NetworkInfoImpl implements NetworkInfo {
  const NetworkInfoImpl(this._connectionChecker);

  final InternetConnectionChecker _connectionChecker;

  /// Highly available hosts probed with a HEAD request; any HTTP response
  /// counts as online. Replaces the package defaults, which are demo APIs.
  static final List<AddressCheckOption> checkAddresses = [
    AddressCheckOption(
      uri: Uri.parse('https://www.google.com/generate_204'),
      timeout: _checkTimeout,
    ),
    AddressCheckOption(
      uri: Uri.parse('https://one.one.one.one'),
      timeout: _checkTimeout,
    ),
  ];

  static const Duration _checkTimeout = Duration(seconds: 3);

  @override
  Future<bool> get isConnected => _connectionChecker.hasConnection;
}
