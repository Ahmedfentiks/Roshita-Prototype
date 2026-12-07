import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/save_reminder_use_case.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/set_reminder_pause_use_case.dart';
import 'package:roshita/features/notifications/domain/repos/notification_preferences_repo/notification_preferences_repo.dart';
import 'package:roshita/features/medication_reminders/presentation/views/widgets/reminders_view_body.dart';

class RemindersView extends StatelessWidget {
  const RemindersView({
    super.key,
    required this.save,
    required this.setPause,
    required this.preferences,
  });

  final SaveReminderUseCase save;

  final SetReminderPauseUseCase setPause;

  final NotificationPreferencesRepo preferences;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: RemindersViewBody(
        save: save,
        setPause: setPause,
        preferences: preferences,
      ),
    );
  }
}
