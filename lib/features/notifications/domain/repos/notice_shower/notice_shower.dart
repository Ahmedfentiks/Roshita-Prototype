/// Puts a notification on the phone from inside the app. The system shows
/// nothing by itself for a push that arrives while the app is open.
abstract class NoticeShower {
  /// Shows one in the notification shade. Showing the same [id] again replaces
  /// it, so a notification learnt of twice appears once.
  Future<void> show({
    required String id,
    required String title,
    required String body,
  });

  /// Fires when one of these notices is tapped.
  Stream<void> get taps;
}

/// Where the phone can show nothing, such as in a web build.
class SilentNotices implements NoticeShower {
  const SilentNotices();

  @override
  Future<void> show({
    required String id,
    required String title,
    required String body,
  }) async {}

  @override
  Stream<void> get taps => const Stream.empty();
}
