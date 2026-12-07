import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:roshita/core/errors/failure_messages.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';
import 'package:roshita/features/medication_reminders/domain/repos/reminder_scheduler/reminder_scheduler.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder_failure.dart';
import 'package:roshita/features/medication_reminders/domain/helpers/reminder_suggestions.dart';
import 'package:roshita/l10n/app_localizations.dart';

extension ReminderLabels on AppLocalizations {
  String frequencyLabel(DoseFrequency frequency) => switch (frequency) {
    DoseFrequency.onceDaily => frequencyOnceDaily,
    DoseFrequency.every12Hours => frequencyEvery12Hours,
    DoseFrequency.threeTimesDaily => frequencyThreeTimesDaily,
    DoseFrequency.every8Hours => frequencyEvery8Hours,
    DoseFrequency.fourTimesDaily => frequencyFourTimesDaily,
    DoseFrequency.every6Hours => frequencyEvery6Hours,
    DoseFrequency.bedtime => frequencyBedtime,
  };

  String mealTimingName(MealTiming meal) => switch (meal) {
    MealTiming.anyTime => mealAnyTime,
    MealTiming.beforeFood => mealBeforeFood,
    MealTiming.withFood => mealWithFood,
    MealTiming.afterFood => mealAfterFood,
    MealTiming.emptyStomach => mealEmptyStomach,
  };

  /// Explains how the times were moved, or null where they were not.
  String? mealTimingNote(MealTiming meal) => switch (meal) {
    MealTiming.anyTime => null,
    MealTiming.beforeFood => mealBeforeFoodNote,
    MealTiming.withFood => mealWithFoodNote,
    MealTiming.afterFood => mealAfterFoodNote,
    MealTiming.emptyStomach => mealEmptyStomachNote,
  };

  /// The text a suggested dose puts in the dose field.
  String doseLabel(DoseSuggestion dose) {
    final count = dose.amount.round();
    return switch (dose.unit) {
      DoseUnit.tablet when dose.amount == 0.5 => doseHalfTablet,
      DoseUnit.tablet => doseTablets(count),
      DoseUnit.capsule => doseCapsules(count),
      DoseUnit.milliliter => doseMilliliters(
        dose.amount == dose.amount.roundToDouble()
            ? '$count'
            : '${dose.amount}',
      ),
      DoseUnit.drop => doseDrops(count),
      DoseUnit.puff => dosePuffs(count),
      DoseUnit.sachet => doseSachets(count),
      DoseUnit.injection => doseInjection,
      DoseUnit.applyThin => doseApplyThin,
    };
  }

  /// For example "1 capsule  •  3 times daily".
  String reminderSummary(Reminder reminder) {
    final frequency = switch (reminder.timesPerDay) {
      0 => asNeeded,
      1 => daily,
      final times => timesDaily(times),
    };
    return [
      if (reminder.dose.isNotEmpty) reminder.dose,
      frequency,
    ].join('  •  ');
  }

  String reminderNotificationText(Reminder reminder) => reminder.dose.isEmpty
      ? reminder.medication
      : reminderNotificationBody(reminder.medication, reminder.dose);

  /// What to say after saving, when the device holds reminders back.
  String? reminderPermissionNote(ReminderPermission? permission) =>
      switch (permission) {
        ReminderPermission.denied => reminderNotificationsDenied,
        ReminderPermission.inexact => reminderInexact,
        ReminderPermission.granted || null => null,
      };

  String reminderFailureMessage(Failure failure) => switch (failure) {
    ReminderFailure(error: ReminderError.emptyMedication) =>
      errorEmptyReminderMedication,
    ReminderFailure(error: ReminderError.tooManyTimes) =>
      errorTooManyReminderTimes,
    ReminderFailure(error: ReminderError.invalidPeriod) =>
      errorInvalidReminderPeriod,
    ReminderFailure(error: ReminderError.periodTooLong) =>
      errorReminderPeriodTooLong,
    ReminderFailure(error: ReminderError.periodEnded) =>
      errorReminderPeriodEnded,
    _ => describe(failure),
  };
}

extension ReminderContext on BuildContext {
  /// "Dec 3 – Dec 9", with the year when it is not this one.
  String formatPeriod(ReminderPeriod period) {
    final thisYear = DateTime.now().year;
    final short = period.start.year == thisYear && period.end.year == thisYear;
    String date(DateTime day) => short ? formatDayMonth(day) : formatDate(day);
    return l10n.reminderPeriodLine(date(period.start), date(period.end));
  }

  /// "Today at 9:34 PM", "Tomorrow at 1:34 PM", or the date and the time.
  String formatDoseTime(DateTime at) {
    final now = DateTime.now();
    final time = formatTime(at);
    if (DateUtils.isSameDay(at, now)) return l10n.todayAt(time);
    if (DateUtils.isSameDay(at, DateTime(now.year, now.month, now.day + 1))) {
      return l10n.tomorrowAt(time);
    }
    return l10n.dateAt(formatDate(at), time);
  }

  /// "Today", "Tomorrow", or a day such as "Fri, Dec 5".
  String formatDayHeading(DateTime day) {
    final now = DateTime.now();
    if (DateUtils.isSameDay(day, now)) return l10n.scheduleToday;
    if (DateUtils.isSameDay(day, DateTime(now.year, now.month, now.day + 1))) {
      return l10n.scheduleTomorrow;
    }
    return (DateFormat.MMMEd(
      l10n.localeName,
    )..useNativeDigits = false).format(day);
  }

  /// A time of day given as minutes after midnight.
  String formatMinutes(int minutes) =>
      formatTime(DateTime(2026, 1, 1, minutes ~/ 60, minutes % 60));
}
