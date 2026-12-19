import 'dart:async';

/// Session-level outcomes detected in network responses.
sealed class SessionEvent {
  const SessionEvent();
}

/// A request that carried the token got 401: the token is no longer valid.
final class SessionExpired extends SessionEvent {
  const SessionExpired();
}

/// The backend reported the account as deactivated (403).
final class AccountDeactivated extends SessionEvent {
  const AccountDeactivated(this.message);

  final String message;
}

/// A route outside the tenant's subscription was called (403), so the cached
/// features are stale.
final class TenantFeatureDisabled extends SessionEvent {
  const TenantFeatureDisabled(this.path);

  final String path;
}

/// Carries [SessionEvent]s from the network layer to the session.
class SessionEvents {
  final StreamController<SessionEvent> _controller =
      StreamController<SessionEvent>.broadcast();

  Stream<SessionEvent> get stream => _controller.stream;

  void add(SessionEvent event) => _controller.add(event);
}
