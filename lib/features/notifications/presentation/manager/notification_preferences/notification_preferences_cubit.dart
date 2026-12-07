import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/features/medication_reminders/domain/usecases/sync_reminders_use_case.dart';
import 'package:roshita/features/notifications/domain/entities/notification_preferences.dart';
import 'package:roshita/features/notifications/domain/repos/notification_preferences_repo/notification_preferences_repo.dart';

class NotificationPreferencesCubit extends Cubit<NotificationPreferences> {
  NotificationPreferencesCubit({
    required this.notificationPreferencesRepo,
    required this.syncRemindersUseCase,
  }) : super(notificationPreferencesRepo.read());

  final NotificationPreferencesRepo notificationPreferencesRepo;
  final SyncRemindersUseCase syncRemindersUseCase;

  /// Applies the change right away and rolls it back if saving fails. Turning
  /// medication reminders off cancels them on the device, and on again
  /// schedules them again.
  Future<void> update(NotificationPreferences preferences) async {
    final previous = state;
    emit(preferences);
    final result = await notificationPreferencesRepo.save(preferences);
    if (isClosed) return;
    if (result.isLeft()) return emit(previous);
    await syncRemindersUseCase();
  }
}
