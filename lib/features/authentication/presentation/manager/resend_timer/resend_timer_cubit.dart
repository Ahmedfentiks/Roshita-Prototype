import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/errors/failures.dart';

/// Counts down the seconds until another email may be requested. The server
/// sends at most one every two minutes per account.
class ResendTimerCubit extends Cubit<int> {
  ResendTimerCubit({
    required this.send,
    this.cooldownSeconds = defaultCooldown,
    bool startCoolingDown = true,
  }) : super(startCoolingDown ? cooldownSeconds : 0) {
    if (startCoolingDown) _start();
  }

  static const defaultCooldown = 120;

  final Future<Either<Failure, Unit>> Function(String email) send;
  final int cooldownSeconds;
  Timer? _timer;

  /// Gives back the failure, or null when the request went through.
  Future<Failure?> resend(String email) async {
    if (state > 0) return null;
    emit(cooldownSeconds);
    _start();
    final result = await send(email);
    return result.fold((failure) => failure, (_) => null);
  }

  void _start() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state <= 1) timer.cancel();
      if (!isClosed) emit(state - 1);
    });
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
