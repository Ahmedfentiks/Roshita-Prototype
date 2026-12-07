import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/functions/day_of.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/functions/show_app_dialog.dart';
import 'package:roshita/core/widgets/app_dialog.dart';
import 'package:roshita/core/widgets/app_switch.dart';
import 'package:roshita/core/widgets/app_text_field.dart';
import 'package:roshita/core/widgets/error_banner.dart';
import 'package:roshita/core/widgets/info_note.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/core/widgets/secondary_button.dart';
import 'package:roshita/core/widgets/segmented_control.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';
import 'package:roshita/features/medication_reminders/domain/helpers/reminder_suggestions.dart';
import 'package:roshita/features/medication_reminders/presentation/manager/reminder_form/reminder_form_cubit.dart';
import 'package:roshita/features/medication_reminders/presentation/views/helpers/reminder_labels.dart';
import 'package:roshita/features/medication_reminders/presentation/views/widgets/date_row.dart';
import 'package:roshita/features/medication_reminders/presentation/views/widgets/reminder_suggestion_chips.dart';
import 'package:roshita/features/medication_reminders/presentation/views/widgets/time_row.dart';

/// The content of [ReminderFormView].
class ReminderFormViewBody extends StatefulWidget {
  const ReminderFormViewBody({super.key, required this.initial});

  /// A saved reminder to edit, or a draft to start from.
  final Reminder initial;

  @override
  State<ReminderFormViewBody> createState() => _ReminderFormViewBodyState();
}

class _ReminderFormViewBodyState extends State<ReminderFormViewBody> {
  late final _medication = TextEditingController(
    text: widget.initial.medication,
  );
  late final _dose = TextEditingController(text: widget.initial.dose);
  late List<int> _times = [...widget.initial.times]..sort();
  late bool _alarm = widget.initial.ringsAsAlarm;

  /// The quick setup choices, which fill the times until they are edited by
  /// hand.
  DoseFrequency? _frequency;
  MealTiming _meal = MealTiming.anyTime;

  /// Whether it is for a period of days rather than every day.
  late bool _hasPeriod = widget.initial.period != null;
  late DateTime _start = widget.initial.period?.start ?? dayOf(DateTime.now());
  late DateTime _end =
      widget.initial.period?.end ??
      DateTime(_start.year, _start.month, _start.day + 6);

  bool get _isEditing => widget.initial.id.isNotEmpty;

  @override
  void dispose() {
    _medication.dispose();
    _dose.dispose();
    super.dispose();
  }

  void _applyQuickSetup({DoseFrequency? frequency, MealTiming? meal}) {
    setState(() {
      final before = _meal;
      _frequency = frequency ?? _frequency;
      _meal = meal ?? _meal;
      if (_frequency case final chosen?) {
        _times = suggestedTimes(chosen, _meal);
      } else if (_meal != before) {
        // Times set by hand move by the difference between the two choices.
        const day = 24 * 60;
        final shift = _meal.offsetMinutes - before.offsetMinutes;
        _times = {
          for (final time in _times) (time + shift + day) % day,
        }.toList()..sort();
      }
    });
    context.read<ReminderFormCubit>().reset();
  }

  Future<void> _pickTime({int? replacing}) async {
    final current = replacing ?? (_times.isEmpty ? 8 * 60 : _times.last);
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: current ~/ 60, minute: current % 60),
    );
    if (picked == null || !mounted) return;
    final minutes = picked.hour * 60 + picked.minute;
    setState(() {
      _frequency = null;
      _times = {
        for (final time in _times)
          if (time != replacing) time,
        minutes,
      }.toList()..sort();
    });
    context.read<ReminderFormCubit>().reset();
  }

  Future<void> _pickDate({required bool start}) async {
    final today = dayOf(DateTime.now());
    final picked = await showDatePicker(
      context: context,
      initialDate: start ? _start : _end,
      // A period that began earlier keeps its start.
      firstDate: start ? (_start.isBefore(today) ? _start : today) : _start,
      lastDate: DateTime(today.year + 3, today.month, today.day),
    );
    if (picked == null || !mounted) return;
    setState(() {
      if (start) {
        // Moving the start moves the end with it when it would come first.
        final length = daysBetween(_start, _end);
        _start = dayOf(picked);
        if (_end.isBefore(_start)) {
          _end = DateTime(_start.year, _start.month, _start.day + length);
        }
      } else {
        _end = dayOf(picked);
      }
    });
    context.read<ReminderFormCubit>().reset();
  }

  void _save() => context.read<ReminderFormCubit>().save(
    widget.initial.copyWith(
      medication: _medication.text,
      dose: _dose.text,
      times: _times,
      enabled: _isEditing ? widget.initial.enabled : true,
      ringsAsAlarm: _alarm,
      period: () =>
          _hasPeriod ? ReminderPeriod(start: _start, end: _end) : null,
    ),
  );

  Future<void> _confirmDelete() async {
    final l10n = context.l10n;
    final confirmed = await showAppDialog<bool>(
      context,
      dialog: AppDialog(
        icon: Icon(
          Icons.delete_outline,
          size: 40,
          color: context.colors.errorText,
        ),
        title: l10n.deleteReminderTitle,
        message: l10n.deleteReminderBody(widget.initial.medication),
        actions: [
          Builder(
            builder: (dialogContext) => PrimaryButton(
              label: l10n.delete,
              isDestructive: true,
              onPressed: () => Navigator.of(dialogContext).pop(true),
            ),
          ),
        ],
      ),
    );
    if ((confirmed ?? false) && mounted) {
      await context.read<ReminderFormCubit>().delete(widget.initial.id);
    }
  }

  void _onSaved(BuildContext context) {
    final cubit = context.read<ReminderFormCubit>();
    final l10n = context.l10n;
    final note = l10n.reminderPermissionNote(cubit.permission);
    context
      ..showMessage(
        note ?? (cubit.deleted ? l10n.reminderDeleted : l10n.reminderSaved),
      )
      ..popOrGo(AppRouter.remindersPath);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;

    return BlocConsumer<ReminderFormCubit, SubmissionState>(
      listener: (context, state) {
        if (state is SubmissionSuccess) _onSaved(context);
      },
      builder: (context, state) => ScrollableContent(
        children: [
          ScreenHeader(
            title: _isEditing ? l10n.editReminder : l10n.newReminder,
            onBack: () => context.popOrGo(AppRouter.remindersPath),
          ),
          const SizedBox(height: 28),
          AppTextField(
            label: l10n.reminderMedicationLabel,
            hint: l10n.reminderMedicationHint,
            controller: _medication,
            variant: AppTextFieldVariant.outlined,
            textInputAction: TextInputAction.next,
            onChanged: (_) {
              // The suggested doses follow the form of the medicine.
              setState(() {});
              context.read<ReminderFormCubit>().reset();
            },
          ),
          const SizedBox(height: 14),
          AppTextField(
            label: l10n.dose,
            hint: l10n.reminderDoseHint,
            controller: _dose,
            variant: AppTextFieldVariant.outlined,
            onChanged: (_) {
              setState(() {});
              context.read<ReminderFormCubit>().reset();
            },
          ),
          const SizedBox(height: 10),
          DoseSuggestionChips(
            medication: _medication.text,
            dose: _dose.text,
            onPick: (value) {
              setState(() => _dose.text = value);
              context.read<ReminderFormCubit>().reset();
            },
          ),
          const SizedBox(height: 24),
          Text(
            l10n.reminderTimesLabel,
            style: Styles.subtitleSemiBold.copyWith(color: colors.textPrimary),
          ),
          const SizedBox(height: 12),
          TimeSuggestionChips(
            frequency: _frequency,
            meal: _meal,
            onFrequency: (value) => _applyQuickSetup(frequency: value),
            onMeal: (value) => _applyQuickSetup(meal: value),
          ),
          const SizedBox(height: 16),
          if (_times.isNotEmpty)
            AppCard(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Column(
                children: [
                  for (final (index, minutes) in _times.indexed) ...[
                    if (index > 0) Divider(height: 1, color: colors.tintSoft),
                    TimeRow(
                      minutes: minutes,
                      onTap: () => _pickTime(replacing: minutes),
                      onRemove: () {
                        setState(() {
                          _frequency = null;
                          _times = [..._times]..remove(minutes);
                        });
                        context.read<ReminderFormCubit>().reset();
                      },
                    ),
                  ],
                ],
              ),
            )
          else
            InfoNote(text: l10n.reminderNoTimesNote),
          const SizedBox(height: 12),
          if (_times.length < Reminder.maxTimesPerDay)
            SecondaryButton(
              label: l10n.addReminderTime,
              leadingIcon: Icons.add_alarm,
              onPressed: _pickTime,
            ),
          const SizedBox(height: 24),
          Text(
            l10n.reminderRepeatLabel,
            style: Styles.subtitleSemiBold.copyWith(color: colors.textPrimary),
          ),
          const SizedBox(height: 12),
          SegmentedControl<bool>(
            segments: {false: l10n.everyDay, true: l10n.forAPeriod},
            selected: _hasPeriod,
            onSelected: (value) {
              setState(() => _hasPeriod = value);
              context.read<ReminderFormCubit>().reset();
            },
          ),
          const SizedBox(height: 12),
          if (_hasPeriod) ...[
            AppCard(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Column(
                children: [
                  DateRow(
                    label: l10n.periodStarts,
                    date: _start,
                    onTap: () => _pickDate(start: true),
                  ),
                  Divider(height: 1, color: colors.tintSoft),
                  DateRow(
                    label: l10n.periodEnds,
                    date: _end,
                    onTap: () => _pickDate(start: false),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.dayCount(daysBetween(_start, _end) + 1),
              style: Styles.smallParagraphRegular.copyWith(
                color: colors.textMuted,
              ),
            ),
          ] else
            InfoNote(text: l10n.reminderEveryDayNote),
          const SizedBox(height: 20),
          AppCard(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: MergeSemantics(
              child: Row(
                children: [
                  Icon(Icons.alarm, color: colors.accent),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.ringAsAlarm,
                          style: Styles.paragraphMedium.copyWith(
                            color: colors.textPrimary,
                          ),
                        ),
                        Text(
                          l10n.ringAsAlarmNote,
                          style: Styles.smallParagraphRegular.copyWith(
                            color: colors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  AppSwitch(
                    value: _alarm,
                    onChanged: (value) {
                      setState(() => _alarm = value);
                      context.read<ReminderFormCubit>().reset();
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 32),
          if (state is SubmissionFailure) ...[
            ErrorBanner(message: l10n.reminderFailureMessage(state.failure)),
            const SizedBox(height: 10),
          ],
          PrimaryButton(
            label: l10n.saveReminder,
            isLoading: state is SubmissionLoading,
            onPressed: _save,
          ),
          if (_isEditing) ...[
            const SizedBox(height: 12),
            TextButton.icon(
              onPressed: state is SubmissionLoading ? null : _confirmDelete,
              icon: Icon(Icons.delete_outline, color: colors.errorText),
              label: Text(
                l10n.deleteReminder,
                style: Styles.paragraphMedium.copyWith(color: colors.errorText),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
