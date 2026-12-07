import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:roshita/l10n/app_localizations.dart';

extension BuildContextX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);

  // Dates keep the digits 0-9 in Arabic too, like every other number in the app.

  /// A time such as "2:00 PM", in the app language.
  String formatTime(DateTime time) =>
      (DateFormat.jm(l10n.localeName)..useNativeDigits = false).format(time);

  /// A date such as "Nov 5, 2026", in the app language.
  String formatDate(DateTime date) =>
      (DateFormat.yMMMd(l10n.localeName)..useNativeDigits = false).format(date);

  /// A month and year, such as "March 2028".
  String formatMonthYear(DateTime date) =>
      (DateFormat.yMMMM(l10n.localeName)..useNativeDigits = false).format(date);

  /// A date without its year, such as "Sep 1".
  String formatDayMonth(DateTime date) =>
      (DateFormat.MMMd(l10n.localeName)..useNativeDigits = false).format(date);

  /// "Today at 2:00 PM", "Yesterday at 2:00 PM", or a date with its time.
  String formatMoment(DateTime moment) {
    final now = DateTime.now();
    final time = formatTime(moment);
    if (DateUtils.isSameDay(moment, now)) return l10n.todayAt(time);
    final yesterday = DateTime(now.year, now.month, now.day - 1);
    if (DateUtils.isSameDay(moment, yesterday)) return l10n.yesterdayAt(time);
    return l10n.dateAt(formatDate(moment), time);
  }

  void showMessage(String message, {VoidCallback? onRetry}) {
    ScaffoldMessenger.of(this)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          action: onRetry == null
              ? null
              : SnackBarAction(label: l10n.retry, onPressed: onRetry),
        ),
      );
  }

  void showComingSoon() => showMessage(l10n.comingSoon);

  /// Pops the current route, or opens [fallback] when there is nothing to pop.
  void popOrGo(String fallback) => canPop() ? pop() : go(fallback);
}
