import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/features/notifications/domain/entities/notification_feed.dart';

/// Tells a home's bell whether to carry its dot. There is none while the inbox
/// is being read, or when it could not be.
class UnreadNotificationsBuilder extends StatelessWidget {
  const UnreadNotificationsBuilder({super.key, required this.builder});

  final Widget Function(BuildContext context, bool hasUnread) builder;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<
      LoadCubit<NotificationFeed>,
      LoadState<NotificationFeed>
    >(
      builder: (context, state) => builder(
        context,
        state is LoadSuccess<NotificationFeed> && state.data.hasUnread,
      ),
    );
  }
}
