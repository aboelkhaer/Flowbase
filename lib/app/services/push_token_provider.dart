/// Supplies the device push token sent as `fcm_token` on login.
abstract class PushTokenProvider {
  Future<String> getToken();
}

// TODO: Replace with a FirebaseMessaging-backed provider once Firebase is
// configured for this app (firebase_core + firebase_messaging).
class PlaceholderPushTokenProvider implements PushTokenProvider {
  const PlaceholderPushTokenProvider();

  // The backend rejects a login without a non-empty fcm_token. Pushes to this
  // device stay off until a real FCM token is sent.
  @override
  Future<String> getToken() async => 'fcm-not-configured';
}
