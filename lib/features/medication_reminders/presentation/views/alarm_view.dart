import 'package:flutter/material.dart';
import 'package:roshita/features/medication_reminders/domain/entities/alarm_event.dart';
import 'package:roshita/features/medication_reminders/domain/entities/next_doses.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/answer_alarm_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/get_next_doses_use_case.dart';
import 'package:roshita/features/medication_reminders/presentation/views/widgets/alarm_view_body.dart';
import 'package:roshita/features/medication_reminders/presentation/views/widgets/snooze_sheet.dart';
import 'package:dartz/dartz.dart' show Either, Unit;
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';

/// What a ringing reminder opens: the dose, with "Taken", "Snooze", "Skip" and
/// "Dismiss". An answer given from the notification's buttons is recorded
/// straight away. Once the dose is taken or skipped it shows what to take next.
class AlarmView extends StatefulWidget {
  const AlarmView({
    super.key,
    required this.event,
    required this.answer,
    required this.nextDoses,
    required this.onClose,
  });

  final AlarmEvent event;

  final AnswerAlarmUseCase answer;

  final GetNextDosesUseCase nextDoses;

  final VoidCallback onClose;

  @override
  State<AlarmView> createState() => _AlarmViewState();
}

class _AlarmViewState extends State<AlarmView> {
  Reminder? _reminder;
  var _busy = false;

  /// What comes next, once the dose is taken or skipped.
  NextDoses? _after;

  /// Whether the dose [_after] was skipped, not taken.
  var _skipped = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final found = await widget.answer.reminderOf(widget.event);
    if (!mounted) return;
    setState(() => _reminder = found.getOrElse(() => null));
    switch (widget.event.action) {
      case AlarmAction.taken:
        await _markTaken();
      case AlarmAction.snooze:
        await _snooze(AnswerAlarmUseCase.snoozeFor.inMinutes);
      case AlarmAction.opened:
        break;
    }
  }

  Future<void> _run(Future<Either<Failure, Object>> action, String done) async {
    if (_busy) return;
    setState(() => _busy = true);
    final result = await action;
    if (!mounted) return;
    final l10n = context.l10n;
    context.showMessage(result.isRight() ? done : l10n.somethingWentWrong);
    widget.onClose();
  }

  /// Rings again after [minutes].
  Future<void> _snooze(int minutes) {
    final l10n = context.l10n;
    return _run(
      widget.answer.snooze(widget.event, by: Duration(minutes: minutes)),
      l10n.alarmSnoozedFor(l10n.snoozeMinutes(minutes)),
    );
  }

  Future<void> _chooseSnooze() async {
    if (_busy) return;
    final minutes = await showSnoozeSheet(context);
    if (minutes == null || !mounted) return;
    await _snooze(minutes);
  }

  Future<void> _markTaken() =>
      _answer(() => widget.answer.taken(widget.event), skipped: false);

  Future<void> _skip() =>
      _answer(() => widget.answer.skip(widget.event), skipped: true);

  /// Records the answer, then shows what comes next.
  Future<void> _answer(
    Future<Either<Failure, Unit>> Function() answer, {
    required bool skipped,
  }) async {
    if (_busy) return;
    setState(() => _busy = true);
    final done = await answer();
    final next = done.isRight()
        ? await widget.nextDoses(widget.event.reminderId)
        : null;
    if (!mounted) return;
    final l10n = context.l10n;
    // Without what comes next, the answer alone is said.
    if (next == null || next.isLeft()) {
      context.showMessage(
        done.isLeft()
            ? l10n.somethingWentWrong
            : skipped
            ? l10n.doseSkippedTitle
            : l10n.doseMarkedTaken,
      );
      widget.onClose();
      return;
    }
    setState(() {
      _after = next.getOrElse(() => const NextDoses());
      _skipped = skipped;
      _busy = false;
    });
  }

  Future<void> _dismiss() async {
    if (_busy) return;
    setState(() => _busy = true);
    await widget.answer.dismiss(widget.event);
    if (mounted) widget.onClose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      // Leaving without an answer still silences it.
      onPopInvokedWithResult: (didPop, _) {
        if (didPop && !_busy && _after == null) {
          widget.answer.dismiss(widget.event);
        }
      },
      child: AppScaffold(
        body: AlarmViewBody(
          event: widget.event,
          reminder: _reminder,
          busy: _busy,
          after: _after,
          skipped: _skipped,
          onTaken: _markTaken,
          onSnooze: _chooseSnooze,
          onSkip: _skip,
          onDismiss: _dismiss,
          onDone: widget.onClose,
        ),
      ),
    );
  }
}
