/// What each account has done with its notifications. The server keeps no
/// inbox, so this stays on the device: only IDs, and apart for each account.
abstract class NotificationsRepo {
  Set<String> readIds(String accountId);

  Set<String> removedIds(String accountId);

  Future<void> markRead(String accountId, Iterable<String> ids);

  Future<void> remove(String accountId, String id);

  /// Takes back [remove].
  Future<void> restore(String accountId, String id);
}
