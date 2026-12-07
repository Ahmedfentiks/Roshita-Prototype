import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_ce/hive_ce.dart';

/// Opens the app's Hive box encrypted with AES, keeping its key in the
/// Keychain / Keystore, where the JWT already lives.
///
/// An older install has the box in plain text: its entries are moved into the
/// encrypted box the first time. When the box cannot be read at all, for
/// example because the key was lost with a restored backup, it is started
/// again: what it holds is only a cache of the session and local settings,
/// and the user signs in again.
Future<Box<dynamic>> openEncryptedBox(
  String name, {
  FlutterSecureStorage storage = const FlutterSecureStorage(),
}) async {
  const keyName = 'hive.encryption_key';

  final saved = await _readKey(storage, keyName);
  if (saved != null) {
    try {
      return await Hive.openBox<dynamic>(
        name,
        encryptionCipher: HiveAesCipher(saved),
      );
    } on Object {
      await Hive.deleteBoxFromDisk(name);
      return Hive.openBox<dynamic>(
        name,
        encryptionCipher: HiveAesCipher(saved),
      );
    }
  }

  // No key yet: a first run, or an install from before the box was encrypted.
  final legacy = await _takeLegacyEntries(name);
  final key = Hive.generateSecureKey();
  try {
    await storage.write(key: keyName, value: base64Url.encode(key));
  } on Object {
    // Without a saved key the box is started again next time; the app still
    // works.
  }
  final box = await Hive.openBox<dynamic>(
    name,
    encryptionCipher: HiveAesCipher(key),
  );
  await box.putAll(legacy);
  return box;
}

Future<List<int>?> _readKey(
  FlutterSecureStorage storage,
  String keyName,
) async {
  try {
    final text = await storage.read(key: keyName);
    return text == null ? null : base64Url.decode(text);
  } on Object {
    // An unreadable key is as good as none: the box is started again.
    return null;
  }
}

/// What an unencrypted box holds, which is then removed from the disk. Empty
/// when there is none, or when it is not readable.
Future<Map<dynamic, dynamic>> _takeLegacyEntries(String name) async {
  if (!await Hive.boxExists(name)) return {};
  var entries = <dynamic, dynamic>{};
  try {
    final plain = await Hive.openBox<dynamic>(name);
    entries = plain.toMap();
    await plain.close();
  } on Object {
    // Not plain text, such as an encrypted box whose key was lost.
  }
  await Hive.deleteBoxFromDisk(name);
  return entries;
}
