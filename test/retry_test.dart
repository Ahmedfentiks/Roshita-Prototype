import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/network/api_config.dart';
import 'package:roshita/core/utils/network/api_exception.dart';

void main() {
  test('requests wait 60 seconds for the server', () {
    expect(ApiConfig.receiveTimeout, const Duration(seconds: 60));
    expect(ApiConfig.drugReceiveTimeout, const Duration(seconds: 60));
    expect(ApiConfig.chatReceiveTimeout, const Duration(seconds: 60));
  });

  test('Retry shows progress at once, a refresh keeps the content', () async {
    var calls = 0;
    var gate = Completer<void>();
    final cubit = LoadCubit<int>(
      loader: () async {
        calls++;
        await gate.future;
        return calls == 1
            ? left(ServerFailure(ApiErrorKind.timeout))
            : right(calls);
      },
    );
    gate.complete();
    await cubit.load();
    expect(cubit.state, isA<LoadFailure<int>>());

    gate = Completer<void>();
    final retry = cubit.load();
    expect(cubit.state, isA<LoadInProgress<int>>());
    gate.complete();
    await retry;
    expect(cubit.state, isA<LoadSuccess<int>>());

    // Pulling to refresh does not blank the screen.
    gate = Completer<void>();
    final refresh = cubit.load();
    expect(cubit.state, isA<LoadSuccess<int>>());
    gate.complete();
    await refresh;
    await cubit.close();
  });
}
