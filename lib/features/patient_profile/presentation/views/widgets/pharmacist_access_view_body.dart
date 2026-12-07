import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/section_heading.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/errors/failure_messages.dart';
import 'package:roshita/core/manager/action/action_cubit.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/error_banner.dart';
import 'package:roshita/core/widgets/info_note.dart';
import 'package:roshita/core/widgets/load_state_view.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/core/widgets/secondary_button.dart';
import 'package:roshita/features/patient_profile/domain/entities/pharmacist_access.dart';
import 'package:roshita/features/patient_profile/domain/repos/pharmacist_access_repo/pharmacist_access_repo.dart';
import 'package:roshita/features/settings/presentation/views/helpers/show_confirm_dialog.dart';

/// The content of [PharmacistAccessView].
class PharmacistAccessViewBody extends StatefulWidget {
  const PharmacistAccessViewBody({super.key, required this.access});

  final PharmacistAccessRepo access;

  @override
  State<PharmacistAccessViewBody> createState() =>
      _PharmacistAccessViewBodyState();
}

class _PharmacistAccessViewBodyState extends State<PharmacistAccessViewBody> {
  /// What to say once the step in progress succeeds.
  var _done = '';

  void _answer(PharmacistRequest request, {required bool accept}) {
    _done = accept
        ? context.l10n.pharmacistAccepted
        : context.l10n.pharmacistDeclined;
    context.read<ActionCubit>().submit(
      () => widget.access.respond(request.requestId, accept: accept),
    );
  }

  Future<void> _remove(AuthorizedPharmacist pharmacist) async {
    final l10n = context.l10n;
    final confirmed = await showConfirmDialog(
      context,
      icon: Icons.person_remove_outlined,
      title: l10n.removeAccessQuestion,
      message: l10n.removeAccessMessage(pharmacist.pharmacistName),
      confirmLabel: l10n.removeAccessConfirm,
    );
    if (!confirmed || !mounted) return;
    _done = l10n.pharmacistAccessRemoved;
    await context.read<ActionCubit>().submit(
      () => widget.access.revoke(pharmacist.pharmacistId),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final reload = context.read<LoadCubit<PharmacistAccessList>>().load;

    Widget person(String name, String detail, List<Widget> actions) => Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              name,
              style: Styles.paragraphMedium.copyWith(color: colors.textPrimary),
            ),
            Text(
              detail,
              style: Styles.caption.copyWith(color: colors.textMuted),
            ),
            const SizedBox(height: 10),
            ...actions,
          ],
        ),
      ),
    );

    return BlocConsumer<ActionCubit, SubmissionState>(
      listener: (context, state) {
        if (state is SubmissionSuccess) {
          context.showMessage(_done);
        }
        // After a refusal too: the list on screen may be out of date.
        if (state is SubmissionSuccess || state is SubmissionFailure) {
          reload();
        }
      },
      builder: (context, state) {
        final isBusy = state is SubmissionLoading;
        return RefreshIndicator(
          onRefresh: reload,
          child: ScrollableContent(
            alwaysScrollable: true,
            children: [
              ScreenHeader(
                title: l10n.pharmacistAccess,
                onBack: () => context.popOrGo(AppRouter.homePath),
              ),
              const SizedBox(height: 16),
              InfoNote(text: l10n.pharmacistAccessNote),
              if (state case SubmissionFailure(:final failure)) ...[
                const SizedBox(height: 12),
                ErrorBanner(message: l10n.describe(failure)),
              ],
              LoadStateView<PharmacistAccessList>(
                builder: (context, list) => Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SectionHeading(l10n.pharmacistRequestsHeading, top: 24),
                    if (list.requests.isEmpty)
                      InfoNote(text: l10n.noPharmacistRequests),
                    for (final request in list.requests)
                      person(
                        request.pharmacistName,
                        l10n.pharmacistAskedOn(
                          context.formatDate(request.requestedAt.toLocal()),
                        ),
                        [
                          // Said before the choice, not after it.
                          Text(
                            l10n.sharedIfAccepted,
                            style: Styles.smallParagraphRegular.copyWith(
                              color: colors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 10),
                          PrimaryButton(
                            label: l10n.acceptRequest,
                            onPressed: isBusy
                                ? null
                                : () => _answer(request, accept: true),
                          ),
                          const SizedBox(height: 8),
                          SecondaryButton(
                            label: l10n.declineRequest,
                            onPressed: isBusy
                                ? null
                                : () => _answer(request, accept: false),
                          ),
                        ],
                      ),
                    SectionHeading(l10n.authorizedPharmacistsHeading, top: 24),
                    if (list.authorized.isEmpty)
                      InfoNote(text: l10n.noAuthorizedPharmacists),
                    for (final pharmacist in list.authorized)
                      person(
                        pharmacist.pharmacistName,
                        l10n.accessSince(
                          context.formatDate(pharmacist.approvedAt.toLocal()),
                        ),
                        [
                          SecondaryButton(
                            label: l10n.removeAccess,
                            onPressed: isBusy
                                ? null
                                : () => _remove(pharmacist),
                          ),
                        ],
                      ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
