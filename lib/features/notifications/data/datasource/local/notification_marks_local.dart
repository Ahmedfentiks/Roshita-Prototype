import 'package:roshita/core/utils/storage/key_value_store.dart';

/// What an account can do to a notification.
enum NotificationMark { read, removed }

/// The IDs of the notifications each account has read or removed on this
/// device.
class NotificationMarksLocal {
  const NotificationMarksLocal({required this.keyValueStore});

  /// Far more of each than the inbox shows at once.
  static const maxKept = 500;

  final KeyValueStore keyValueStore;

  static String _key(NotificationMark mark, String accountId) =>
      '${mark.name}_notifications:$accountId';

  Set<String> ids(NotificationMark mark, String accountId) {
    final stored = keyValueStore.read(_key(mark, accountId));
    return stored is List ? stored.whereType<String>().toSet() : {};
  }

  /// Keeps the latest ones when there are too many.
  Future<void> add(
    NotificationMark mark,
    String accountId,
    Iterable<String> added,
  ) async {
    final known = ids(mark, accountId);
    final fresh = added.where((id) => !known.contains(id)).toList();
    if (fresh.isEmpty) return;
    final all = [...known, ...fresh];
    await _save(
      mark,
      accountId,
      all.length > maxKept ? all.sublist(all.length - maxKept) : all,
    );
  }

  Future<void> delete(
    NotificationMark mark,
    String accountId,
    String id,
  ) async {
    final known = ids(mark, accountId);
    if (known.remove(id)) await _save(mark, accountId, known.toList());
  }

  Future<void> _save(
    NotificationMark mark,
    String accountId,
    List<String> all,
  ) => keyValueStore.write(_key(mark, accountId), all);
}
