import 'package:roshita/core/utils/storage/key_value_store.dart';

/// The conversations each account has pinned on this device. The server has
/// no pin, so only the IDs are kept here.
class AssistantLocal {
  const AssistantLocal({required this.keyValueStore});

  final KeyValueStore keyValueStore;

  static String _key(String accountId) => 'chat.pinned:$accountId';

  Set<String> pinned(String accountId) {
    final stored = keyValueStore.read(_key(accountId));
    return stored is List ? stored.whereType<String>().toSet() : {};
  }

  Future<void> setPinned(
    String accountId,
    String conversationId, {
    required bool pinned,
  }) async {
    final ids = this.pinned(accountId);
    final changed = pinned
        ? ids.add(conversationId)
        : ids.remove(conversationId);
    if (!changed) return;
    await keyValueStore.write(_key(accountId), ids.toList());
  }
}
