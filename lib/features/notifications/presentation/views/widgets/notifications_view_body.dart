import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/widgets/load_state_view.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/features/authentication/presentation/manager/session/session_cubit.dart';
import 'package:roshita/features/notifications/domain/entities/app_notification.dart';
import 'package:roshita/features/notifications/domain/entities/notification_feed.dart';
import 'package:roshita/features/notifications/presentation/manager/inbox/inbox_cubit.dart';
import 'package:roshita/features/notifications/presentation/views/widgets/notification_card.dart';
import 'package:roshita/features/notifications/presentation/views/widgets/notification_filter_bar.dart';
import 'package:roshita/features/notifications/presentation/views/widgets/swipe_to_remove.dart';

/// The content of [NotificationsView].
class NotificationsViewBody extends StatefulWidget {
  const NotificationsViewBody({super.key});

  @override
  State<NotificationsViewBody> createState() => _NotificationsViewBodyState();
}

class _NotificationsViewBodyState extends State<NotificationsViewBody> {
  /// Null shows every category.
  NotificationCategory? _filter;

  /// Opens a page above the inbox, which may change what it should list.
  Future<void> _show(String path) async {
    final inbox = context.read<InboxCubit>();
    await context.push(path);
    if (!inbox.isClosed) await inbox.load();
  }

  /// Removes at once, and offers to take it back.
  void _remove(AppNotification notification) {
    final inbox = context.read<InboxCubit>();
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    inbox.remove(notification);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(l10n.notificationRemoved),
          action: SnackBarAction(
            label: l10n.undo,
            onPressed: () => inbox.restore(notification),
          ),
          // With an action it would otherwise stay until pressed.
          persist: false,
          duration: const Duration(seconds: 5),
        ),
      );
  }

  Future<void> _open(AppNotification notification) async {
    final id = notification.targetId;
    // Entering a notification is reading it.
    await context.read<InboxCubit>().markRead([notification.id]);
    if (!mounted) return;
    switch (notification.type) {
      case NotificationType.pharmacistRequest:
        await _show(AppRouter.myPharmacistsPath);
      case NotificationType.prescriptionAdded ||
          NotificationType.recordedPrescription ||
          NotificationType.dispensed ||
          NotificationType.prescriptionCancelled:
        await _show(AppRouter.prescriptionPath(id));
      case NotificationType.accessGranted:
        // The server names the request, not the patient: the list of the
        // pharmacist's patients is where it shows.
        await _show(
          id.isEmpty
              ? PharmacistRoutes.homePath
              : PharmacistRoutes.patientPath(id),
        );
      case NotificationType.accessRejected:
        await _show(PharmacistRoutes.lookupPath);
      case NotificationType.accessRevoked:
        await _show(PharmacistRoutes.homePath);
      // An announcement is all there is: nothing to open.
      case NotificationType.announcement:
        break;
    }
  }

  Widget _note(BuildContext context, String text) => Text(
    text,
    textAlign: TextAlign.center,
    style: Styles.paragraphRegular.copyWith(
      color: context.colors.textSecondary,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final inbox = context.read<InboxCubit>();
    return RefreshIndicator(
      onRefresh: inbox.load,
      child: ScrollableContent(
        alwaysScrollable: true,
        children: [
          ScreenHeader(
            title: context.l10n.notifications,
            onBack: () => context.popOrGo(AppRouter.signedInLocation()),
          ),
          const SizedBox(height: 24),
          NotificationFilterBar(
            selected: _filter,
            onSelected: (filter) => setState(() => _filter = filter),
          ),
          const SizedBox(height: 16),
          LoadStateView<NotificationFeed>(
            builder: (context, feed) {
              final visible = feed.items
                  .where(
                    (item) => _filter == null || item.type.category == _filter,
                  )
                  .toList();
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (feed.hasUnread)
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: TextButton.icon(
                        onPressed: () => inbox.markRead([
                          for (final item in feed.items) item.id,
                        ]),
                        icon: const Icon(Icons.done_all),
                        label: Text(
                          context.l10n.markAllAsRead,
                          style: Styles.smallParagraphSemiBold,
                        ),
                      ),
                    ),
                  const SizedBox(height: 16),
                  // With a part missing, an empty list is not "nothing yet".
                  if (!feed.isComplete) ...[
                    _note(context, context.l10n.notificationsIncomplete),
                    const SizedBox(height: 24),
                  ] else if (visible.isEmpty)
                    _note(context, context.l10n.noNotifications),
                  for (final notification in visible)
                    Padding(
                      key: ValueKey(notification.id),
                      padding: const EdgeInsets.only(bottom: 24),
                      child: SwipeToRemove(
                        key: ValueKey(notification.id),
                        onRemove: () => _remove(notification),
                        child: NotificationCard(
                          notification: notification,
                          onTap: () => _open(notification),
                          onMarkRead: () => inbox.markRead([notification.id]),
                          onRemove: () => _remove(notification),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
