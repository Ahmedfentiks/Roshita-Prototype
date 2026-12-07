import 'package:hive_ce/hive_ce.dart';

/// Minimal persistence contract used by the local data sources.
abstract class KeyValueStore {
  Object? read(String key);

  Future<void> write(String key, Object value);

  Future<void> delete(String key);
}

class HiveKeyValueStore implements KeyValueStore {
  HiveKeyValueStore({required this.box});

  static const boxName = 'roshita';

  final Box<dynamic> box;

  @override
  Object? read(String key) => box.get(key) as Object?;

  @override
  Future<void> write(String key, Object value) => box.put(key, value);

  @override
  Future<void> delete(String key) => box.delete(key);
}

class InMemoryKeyValueStore implements KeyValueStore {
  final Map<String, Object> _values = {};

  @override
  Object? read(String key) => _values[key];

  @override
  Future<void> write(String key, Object value) async => _values[key] = value;

  @override
  Future<void> delete(String key) async => _values.remove(key);
}
