import 'dart:io';

import 'package:flutter/services.dart';
import 'package:roshita/core/utils/network/token_store.dart';
import 'package:roshita/core/utils/storage/key_value_store.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/qr_camera.dart';

import 'fake_api.dart';
import 'fake_camera.dart';
import 'fake_google.dart';
import 'fake_notices.dart';
import 'fake_push.dart';
import 'fake_scheduler.dart';

/// The stand-ins a test can reach after [setUpDependencies].
late FakeApi fakeApi;
late FakeReminderScheduler fakeScheduler;
late FakePushRegistrar fakePush;
late FakeGoogleTokenSource fakeGoogle;
late FakeNoticeShower fakeNotices;
late InMemoryTokenStore fakeTokens;
late InMemoryKeyValueStore fakeStore;

/// Fresh in-memory dependencies, with a fake server instead of the network
/// and no font downloads. The cameras and the notification scheduler are
/// stand-ins too.
Future<void> setUpDependencies({
  FakeApi? api,
  QrCamera? qrCamera,
}) async {
  Styles.useGoogleFonts = false;
  await _loadRoboto();
  await getIt.reset();
  fakeApi = api ?? FakeApi();
  fakeScheduler = FakeReminderScheduler();
  fakePush = FakePushRegistrar();
  fakeGoogle = FakeGoogleTokenSource();
  fakeNotices = FakeNoticeShower();
  fakeTokens = InMemoryTokenStore();
  fakeStore = InMemoryKeyValueStore();
  setupServiceLocator(
    fakeStore,
    tokens: fakeTokens,
    scheduler: fakeScheduler,
    push: fakePush,
    google: fakeGoogle,
    notices: fakeNotices,
    api: fakeApiClient(fakeApi, fakeTokens),
    latency: Duration.zero,
    qrCamera: qrCamera ?? FakeQrCamera(),
  );
}

bool _fontsLoaded = false;

/// The default test font draws every glyph as a square, which reports layout
/// overflows that real text would not cause. Uses the SDK copy of Roboto.
Future<void> _loadRoboto() async {
  final root = Platform.environment['FLUTTER_ROOT'];
  if (_fontsLoaded || root == null) return;
  _fontsLoaded = true;

  final folder = '$root/bin/cache/artifacts/material_fonts';
  final roboto = FontLoader('Roboto');
  for (final weight in ['Regular', 'Medium', 'Bold']) {
    final file = File('$folder/Roboto-$weight.ttf');
    if (!file.existsSync()) return;
    roboto.addFont(Future.value(ByteData.sublistView(file.readAsBytesSync())));
  }
  await roboto.load();
}
