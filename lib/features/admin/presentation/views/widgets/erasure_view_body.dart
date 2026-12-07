import 'package:roshita/features/admin/presentation/views/widgets/admin_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/role_routes/admin_routes.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/icon_badge.dart';
import 'package:roshita/core/widgets/info_note.dart';
import 'package:roshita/core/widgets/load_state_view.dart';
import 'package:roshita/core/widgets/record_card.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/features/admin/domain/entities/erasure_request.dart';
import 'package:roshita/features/admin/presentation/views/helpers/admin_labels.dart';
import 'package:roshita/features/admin/presentation/views/widgets/empty_list_note.dart';
import 'package:roshita/features/admin/presentation/views/helpers/erasure_number.dart';
import 'package:roshita/features/admin/presentation/views/erasure_view.dart';

/// The content of [ErasureView].
class ErasureViewBody extends StatelessWidget {
  const ErasureViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return RefreshIndicator(
      onRefresh: context.read<LoadCubit<List<ErasureRequest>>>().load,
      child: ScrollableContent(
        alwaysScrollable: true,
        children: [
          AdminHeader(title: l10n.erasureTitle),
          Text(l10n.erasureSubtitle),
          const SizedBox(height: 16),
          InfoNote(text: l10n.erasureNoDetailsNote),
          const SizedBox(height: 12),
          LoadStateView<List<ErasureRequest>>(
            builder: (context, requests) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (requests.isEmpty)
                  EmptyListNote(text: l10n.noErasureRequests),
                for (final request in requests)
                  Padding(
                    key: ValueKey(request.prescriptionId),
                    padding: const EdgeInsets.only(bottom: 12),
                    child: RecordCard(
                      leading: const IconBadge(
                        icon: AppIconData(Icons.delete_sweep_outlined),
                        size: 44,
                        iconSize: 22,
                      ),
                      title: erasureNumber(request.prescriptionId),
                      lines: [
                        l10n.erasureReasonName(request.reason),
                        if (request.requestedAt case final asked?)
                          l10n.pharmacistAskedOn(
                            context.formatDate(asked.toLocal()),
                          ),
                        l10n.erasedByItselfOn(
                          context.formatDate(request.eraseAfter.toLocal()),
                        ),
                      ],
                      onTap: () => context.push(
                        AdminRoutes.erasurePath(request.prescriptionId),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
