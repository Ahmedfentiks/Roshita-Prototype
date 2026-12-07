import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/role_routes/admin_routes.dart';
import 'package:roshita/core/manager/action/action_cubit.dart';
import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/app_dropdown.dart';
import 'package:roshita/core/widgets/detail_rows.dart';
import 'package:roshita/core/widgets/error_banner.dart';
import 'package:roshita/core/widgets/footer_scroll_view.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/core/widgets/status_banner.dart';
import 'package:roshita/core/widgets/timeline_list.dart';
import 'package:roshita/features/admin/domain/entities/erasure_request.dart';
import 'package:roshita/features/admin/domain/usecases/erase_walk_in_use_case.dart';
import 'package:roshita/features/admin/presentation/views/helpers/admin_labels.dart';
import 'package:roshita/features/admin/presentation/views/widgets/admin_header.dart';
import 'package:roshita/features/settings/presentation/views/helpers/show_confirm_dialog.dart';
import 'package:roshita/features/admin/presentation/views/helpers/erasure_number.dart';

/// Such as "Erasure requested" for the server's "ErasureRequested".
String _inWords(String action) {
  final words = action
      .replaceAllMapped(RegExp('(?<=[a-z])[A-Z]'), (m) => ' ${m[0]}')
      .toLowerCase();
  return words.isEmpty ? words : words[0].toUpperCase() + words.substring(1);
}

/// The content of [ErasureDetailView], once the record is there.
class ErasureDetailViewBody extends StatefulWidget {
  const ErasureDetailViewBody({
    super.key,
    required this.request,
    required this.erase,
  });

  final ErasureRequest request;
  final EraseWalkInUseCase erase;

  @override
  State<ErasureDetailViewBody> createState() => _ErasureDetailViewBodyState();
}

class _ErasureDetailViewBodyState extends State<ErasureDetailViewBody> {
  late ErasureReason? _reason = widget.request.reason;

  Future<void> _erase() async {
    final l10n = context.l10n;
    final actions = context.read<ActionCubit>();
    var confirmed = false;
    // Without a reason there is nothing to confirm yet.
    if (_reason != null) {
      confirmed = await showConfirmDialog(
        context,
        icon: Icons.delete_forever_outlined,
        title: l10n.eraseQuestion,
        message: l10n.eraseWarning,
        confirmLabel: l10n.eraseConfirm,
      );
      if (!confirmed) return;
    }
    if (!mounted) return;
    await actions.submit(
      () => widget.erase(
        prescriptionId: widget.request.prescriptionId,
        reason: _reason,
        confirmed: confirmed,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final request = widget.request;
    final actions = context.watch<ActionCubit>().state;
    Widget value(String text) => DetailRows.value(context, text);
    String date(DateTime moment) => context.formatDate(moment.toLocal());

    return BlocListener<ActionCubit, SubmissionState>(
      listener: (context, state) {
        if (state is! SubmissionSuccess) return;
        context.showMessage(l10n.detailsErased);
        context.popOrGo(AdminRoutes.homePath);
      },
      child: FooterScrollView(
        onRefresh: context.read<LoadCubit<ErasureRequest>>().load,
        footer: [
          if (actions case SubmissionFailure(:final failure))
            ErrorBanner(message: l10n.adminMessage(failure)),
          if (!request.isErased)
            PrimaryButton(
              label: l10n.eraseDetails,
              isDestructive: true,
              isLoading: actions is SubmissionLoading,
              onPressed: _erase,
            ),
        ],
        children: [
          AdminHeader(title: l10n.erasureRequestTitle),
          AppCard(
            child: DetailRows(
              rows: {
                l10n.prescriptionLabel: value(
                  erasureNumber(request.prescriptionId),
                ),
                l10n.erasureReasonLabel: value(
                  l10n.erasureReasonName(request.reason),
                ),
                if (request.requestedAt case final asked?)
                  l10n.requestedLabel: value(date(asked)),
                if (request.erasedAt case final erased?)
                  l10n.erasedLabel: value(date(erased))
                else
                  l10n.automaticErasureLabel: value(date(request.eraseAfter)),
              },
            ),
          ),
          if (request.history.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(
              l10n.tabHistory,
              style: Styles.smallParagraphSemiBold.copyWith(
                color: colors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            TimelineList(
              entries: [
                for (final event in request.history)
                  TimelineEntry(
                    title: _inWords(event.action),
                    subtitle: [
                      date(event.occurredAt),
                      ?event.userName,
                      ?event.notes,
                    ].join(' · '),
                    status: TimelineStatus.done,
                  ),
              ],
            ),
          ],
          if (!request.isErased) ...[
            const SizedBox(height: 12),
            StatusBanner(tone: StatusTone.critical, message: l10n.eraseWarning),
            const SizedBox(height: 12),
            AppDropdown<ErasureReason>(
              label: l10n.erasureReasonLabel,
              options: {
                for (final reason in ErasureReason.values)
                  reason: l10n.erasureReasonName(reason),
              },
              value: _reason,
              hint: l10n.select,
              onChanged: (reason) {
                setState(() => _reason = reason);
                context.read<ActionCubit>().reset();
              },
            ),
          ],
        ],
      ),
    );
  }
}
