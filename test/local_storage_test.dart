import 'dart:io';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive_ce.dart';
import 'package:roshita/core/utils/network/token_store.dart';
import 'package:roshita/core/utils/storage/encrypted_box.dart';

void main() {
  late Directory dir;

  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    FlutterSecureStorage.setMockInitialValues({});
    dir = Directory.systemTemp.createTempSync('roshita_box');
    Hive.init(dir.path);
  });

  tearDown(() async {
    await Hive.close();
    dir.deleteSync(recursive: true);
  });

  /// The bytes of the box file, which a plain text box shows its values in.
  String fileText() =>
      String.fromCharCodes(File('${dir.path}/roshita.hive').readAsBytesSync());

  test('a new box is encrypted and keeps what is written', () async {
    var box = await openEncryptedBox('roshita');
    await box.put('auth.session', {'email': 'sara@example.com'});
    await box.close();
    expect(fileText(), isNot(contains('sara@example.com')));

    box = await openEncryptedBox('roshita');
    expect((box.get('auth.session') as Map)['email'], 'sara@example.com');
  });

  test('a plain text box from an older install is moved over', () async {
    final plain = await Hive.openBox<dynamic>('roshita');
    await plain.put('onboarding.done', true);
    await plain.put('auth.session', {'email': 'sara@example.com'});
    await plain.close();
    expect(fileText(), contains('sara@example.com'));

    final box = await openEncryptedBox('roshita');
    expect(box.get('onboarding.done'), true);
    expect((box.get('auth.session') as Map)['email'], 'sara@example.com');
    await box.close();
    expect(fileText(), isNot(contains('sara@example.com')));
  });

  test('a box whose key was lost starts again instead of failing', () async {
    final box = await openEncryptedBox('roshita');
    await box.put('auth.session', {'email': 'sara@example.com'});
    await box.close();

    FlutterSecureStorage.setMockInitialValues({});
    final again = await openEncryptedBox('roshita');
    expect(again.get('auth.session'), isNull);
    await again.put('x', 1);
    expect(again.get('x'), 1);
  });

  test('a token that cannot be read does not stop the app', () async {
    final store = SecureTokenStore(storage: _BrokenStorage());
    expect(await store.restore(), isNull);
    expect(store.current, isNull);
  });
}

/// Keystore that fails, as after a restored backup.
class _BrokenStorage extends FlutterSecureStorage {
  @override
  Future<String?> read({
    required String key,
    AndroidOptions? aOptions,
    AppleOptions? iOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) => throw StateError('keystore unavailable');

  @override
  Future<void> delete({
    required String key,
    AndroidOptions? aOptions,
    AppleOptions? iOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) => throw StateError('keystore unavailable');
}
