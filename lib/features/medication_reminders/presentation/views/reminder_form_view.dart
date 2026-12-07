import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';
import 'package:roshita/features/medication_reminders/presentation/views/widgets/reminder_form_view_body.dart';

/// Adds a reminder, or edits [initial] when it has an ID.
class ReminderFormView extends StatelessWidget {
  const ReminderFormView({super.key, required this.initial});

  /// A saved reminder to edit, or a draft to start from.
  final Reminder initial;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(body: ReminderFormViewBody(initial: initial));
  }
}
