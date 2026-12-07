import 'dart:async';

import 'package:roshita/features/notifications/domain/repos/notice_shower/notice_shower.dart';

/// Records the notices the app would have put on the phone.
class FakeNoticeShower implements NoticeShower {
  final shown = <({String id, String title, String body})>[];
  final _taps = StreamController<void>.broadcast();

  void tap() => _taps.add(null);

  @override
  Future<void> show({
    required String id,
    required String title,
    required String body,
  }) async => shown.add((id: id, title: title, body: body));

  @override
  Stream<void> get taps => _taps.stream;
}
