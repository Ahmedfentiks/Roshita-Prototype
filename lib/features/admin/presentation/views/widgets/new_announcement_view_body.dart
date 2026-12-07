import 'dart:math';

import 'package:dartz/dartz.dart' hide State;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/manager/action/action_cubit.dart';
import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/role_routes/admin_routes.dart';
import 'package:roshita/core/widgets/app_text_field.dart';
import 'package:roshita/core/widgets/error_banner.dart';
import 'package:roshita/core/widgets/filter_pills.dart';
import 'package:roshita/core/widgets/footer_scroll_view.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/features/admin/domain/entities/admin_failure.dart';
import 'package:roshita/features/admin/domain/entities/announcement.dart';
import 'package:roshita/features/admin/domain/entities/managed_user.dart';
import 'package:roshita/features/admin/domain/repos/admin_panel_repo/admin_panel_repo.dart';
import 'package:roshita/features/admin/domain/usecases/send_announcement_use_case.dart';
import 'package:roshita/features/admin/presentation/views/widgets/choose_recipients_sheet.dart';
import 'package:roshita/core/widgets/secondary_button.dart';
import 'package:roshita/features/admin/presentation/views/helpers/admin_labels.dart';
import 'package:roshita/features/admin/presentation/views/widgets/admin_header.dart';
import 'package:roshita/features/settings/presentation/views/helpers/show_confirm_dialog.dart';

/// The content of [NewAnnouncementView].
class NewAnnouncementViewBody extends StatefulWidget {
  const NewAnnouncementViewBody({
    super.key,
    required this.send,
    required this.users,
  });

  final SendAnnouncementUseCase send;
  final AdminPanelRepo users;

  @override
  State<NewAnnouncementViewBody> createState() =>
      _NewAnnouncementViewBodyState();
}

class _NewAnnouncementViewBodyState extends State<NewAnnouncementViewBody> {
  final _title = TextEditingController();
  final _body = TextEditingController();
  var _audience = announcementAudiences.first;

  /// Who "Selected users" are. Kept while another audience is looked at.
  var _recipients = <ManagedUser>[];

  /// Names this announcement to the server, so that trying again after a lost
  /// answer does not send it twice. Other words are another announcement.
  var _key = _newKey();
  var _keyed = '';

  static String _newKey() {
    final random = Random.secure();
    return List.generate(
      32,
      (_) => random.nextInt(16).toRadixString(16),
    ).join();
  }

  @override
  void dispose() {
    _title.dispose();
    _body.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final l10n = context.l10n;
    final actions = context.read<ActionCubit>();
    final title = _title.text;
    final body = _body.text;
    final audience = _audience;
    final userIds = audience == selectedAudience
        ? [for (final user in _recipients) user.id]
        : const <String>[];
    // Nothing to ask about when it cannot be sent anyway.
    final problem = widget.send.check(
      title,
      body,
      audience: audience,
      userIds: userIds,
    );
    if (problem != null) {
      await actions.submit(() async => left(AdminFailure(problem)));
      return;
    }
    final confirmed = await showConfirmDialog(
      context,
      icon: Icons.campaign_outlined,
      title: l10n.sendAnnouncementTitle,
      message: l10n.sendAnnouncementBody(
        audience == selectedAudience
            ? l10n.recipientsCount(userIds.length)
            : l10n.audienceName(audience),
      ),
      confirmLabel: l10n.confirmSend,
    );
    if (!confirmed || !mounted) return;
    final content = '$audience\n${userIds.join(',')}\n$title\n$body';
    if (_keyed.isNotEmpty && _keyed != content) _key = _newKey();
    _keyed = content;
    await actions.submit(() async {
      final result = await widget.send(
        audience: audience,
        title: title,
        body: body,
        key: _key,
        userIds: userIds,
      );
      return result.map((sent) {
        if (mounted) {
          context.showMessage(
            sent.alreadySent
                ? l10n.announcementAlreadySent
                : [
                    l10n.announcementSent(sent.recipientCount),
                    // Accounts that cannot sign in get nothing.
                    if (sent.skippedCount > 0)
                      l10n.recipientsSkipped(sent.skippedCount),
                  ].join('\n'),
          );
          context.popOrGo(AdminRoutes.announcementsPath);
        }
        return unit;
      });
    });
  }

  Future<void> _pickRecipients() async {
    FocusScope.of(context).unfocus();
    final actions = context.read<ActionCubit>();
    final picked = await showChooseRecipientsSheet(
      context,
      users: widget.users,
      chosen: _recipients,
      atMost: SendAnnouncementUseCase.maxRecipients,
    );
    if (picked == null || !mounted) return;
    setState(() => _recipients = picked);
    actions.reset();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final actions = context.watch<ActionCubit>();
    final state = actions.state;
    return FooterScrollView(
      footer: [
        if (state case SubmissionFailure(:final failure))
          ErrorBanner(message: l10n.adminMessage(failure)),
        PrimaryButton(
          label: l10n.confirmSend,
          isLoading: state is SubmissionLoading,
          onPressed: _send,
        ),
      ],
      children: [
        AdminHeader(title: l10n.newAnnouncement),
        FilterPills<String>(
          filters: {
            for (final audience in announcementAudiences)
              audience: l10n.audienceName(audience),
          },
          selected: _audience,
          onSelected: (audience) {
            setState(() => _audience = audience);
            actions.reset();
          },
        ),
        if (_audience == selectedAudience) ...[
          const SizedBox(height: 12),
          SecondaryButton(
            label: l10n.chooseRecipients,
            leadingIcon: Icons.person_add_alt,
            onPressed: _pickRecipients,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              for (final user in _recipients)
                InputChip(
                  key: ValueKey(user.id),
                  label: Text(user.fullName),
                  onDeleted: () {
                    setState(
                      () => _recipients = [..._recipients]..remove(user),
                    );
                    actions.reset();
                  },
                ),
            ],
          ),
        ],
        const SizedBox(height: 16),
        AppTextField(
          label: l10n.announcementTitleLabel,
          hint: '',
          controller: _title,
          maxLength: SendAnnouncementUseCase.maxTitle,
          variant: AppTextFieldVariant.outlined,
          onChanged: (_) => actions.reset(),
        ),
        const SizedBox(height: 12),
        AppTextField(
          label: l10n.announcementBodyLabel,
          hint: '',
          controller: _body,
          maxLines: 5,
          maxLength: SendAnnouncementUseCase.maxBody,
          variant: AppTextFieldVariant.outlined,
          onChanged: (_) => actions.reset(),
        ),
      ],
    );
  }
}
