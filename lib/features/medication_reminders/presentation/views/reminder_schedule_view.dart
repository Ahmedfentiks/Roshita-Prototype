import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/medication_reminders/presentation/views/widgets/reminder_schedule_view_body.dart';

/// Every time one medicine is due over the next days.
class ReminderScheduleView extends StatelessWidget {
  const ReminderScheduleView({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppScaffold(body: ReminderScheduleViewBody());
  }
}
