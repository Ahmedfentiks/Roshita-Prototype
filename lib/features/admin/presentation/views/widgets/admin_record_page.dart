import 'package:roshita/core/widgets/loading_placeholder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/core/widgets/footer_scroll_view.dart';
import 'package:roshita/core/widgets/status_banner.dart';
import 'package:roshita/features/admin/presentation/views/helpers/admin_labels.dart';
import 'package:roshita/features/admin/presentation/views/widgets/admin_theme.dart';
import 'package:roshita/features/admin/presentation/views/widgets/admin_header.dart';

/// A page about one record read by a [LoadCubit]. It says why when the record
/// cannot be shown, and [builder] draws it once it is there.
class AdminRecordPage<T> extends StatelessWidget {
  const AdminRecordPage({
    super.key,
    required this.title,
    required this.builder,
  });

  final String title;
  final Widget Function(T record) builder;

  @override
  Widget build(BuildContext context) {
    return AdminTheme(
      child: AppScaffold(
        body: BlocBuilder<LoadCubit<T>, LoadState<T>>(
          builder: (context, state) {
            if (state case LoadSuccess<T>(:final data)) return builder(data);
            if (state case LoadFailure<T>(:final failure)) {
              return FooterScrollView(
                onRefresh: context.read<LoadCubit<T>>().load,
                children: [
                  AdminHeader(title: title),
                  StatusBanner(
                    tone: StatusTone.missing,
                    message: context.l10n.adminMessage(failure),
                  ),
                ],
              );
            }
            return const LoadingPlaceholder();
          },
        ),
      ),
    );
  }
}
