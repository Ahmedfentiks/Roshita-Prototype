import 'package:flutter/material.dart';
import 'package:roshita/core/functions/show_app_dialog.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/theme/app_colors.dart';
import 'package:roshita/core/widgets/app_dialog.dart';
import 'package:roshita/core/widgets/app_text_field.dart';
import 'package:roshita/core/widgets/filter_pills.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/features/admin/domain/entities/managed_user.dart';
import 'package:roshita/features/admin/domain/usecases/manage_user_use_case.dart';
import 'package:roshita/features/admin/presentation/views/helpers/admin_labels.dart';

/// What the person typed in a dialog's fields, in order.
typedef _Texts = List<String>;

/// A dialog with text fields and a choice to confirm or leave. Closing it
/// answers null.
class _FormDialog<T> extends StatefulWidget {
  const _FormDialog({
    required this.icon,
    required this.title,
    required this.message,
    required this.confirmLabel,
    required this.fields,
    required this.answer,
    this.isDestructive = false,
    this.extra,
  });

  final IconData icon;
  final String title;
  final String message;
  final String confirmLabel;
  final bool isDestructive;

  /// Label, hint and starting text of each field.
  final List<({String label, String hint, String initial})> fields;

  /// A control of its own, drawn above the fields. It calls the function it
  /// is given to show a change.
  final Widget Function(BuildContext context, VoidCallback changed)? extra;

  /// What the dialog answers, from the fields.
  final T Function(_Texts texts) answer;

  @override
  State<_FormDialog<T>> createState() => _FormDialogState<T>();
}

class _FormDialogState<T> extends State<_FormDialog<T>> {
  late final _controllers = [
    for (final field in widget.fields)
      TextEditingController(text: field.initial),
  ];

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppDialog(
      icon: CircleAvatar(
        radius: 32,
        backgroundColor: AppColors.main2,
        child: Icon(widget.icon, size: 36, color: AppColors.main),
      ),
      title: widget.title,
      message: widget.message,
      content: Column(
        children: [
          if (widget.extra case final extra?) ...[
            extra(context, () => setState(() {})),
            const SizedBox(height: 12),
          ],
          for (final (index, field) in widget.fields.indexed) ...[
            if (index > 0) const SizedBox(height: 12),
            AppTextField(
              label: field.label,
              hint: field.hint,
              controller: _controllers[index],
              variant: AppTextFieldVariant.outlined,
            ),
          ],
        ],
      ),
      actions: [
        PrimaryButton(
          label: l10n.cancel,
          minHeight: 40,
          onPressed: () => Navigator.of(context).pop(),
        ),
        PrimaryButton(
          label: widget.confirmLabel,
          minHeight: 40,
          isDestructive: widget.isDestructive,
          onPressed: () =>
              Navigator.of(context)
                  .pop(widget.answer([for (final c in _controllers) c.text])),
        ),
      ],
    );
  }
}

Future<T?> _show<T>(BuildContext context, Widget dialog) =>
    showAppDialog<T>(context, dialog: dialog);

/// The new full name, or null.
Future<String?> showNameDialog(BuildContext context, String current) {
  final l10n = context.l10n;
  return _show(
    context,
    _FormDialog<String>(
      icon: Icons.edit_outlined,
      title: l10n.actionEditName,
      message: '',
      confirmLabel: l10n.saveName,
      fields: [(label: l10n.adminFullName, hint: '', initial: current)],
      answer: (texts) => texts.first,
    ),
  );
}

/// How long the account is suspended and why, or null.
Future<({DateTime until, String reason})?> showSuspendDialog(
  BuildContext context,
) {
  final l10n = context.l10n;
  var until = DateTime.now().add(const Duration(days: 7));
  return _show(
    context,
    _FormDialog<({DateTime until, String reason})>(
      icon: Icons.pause_circle_outline,
      title: l10n.suspendTitle,
      message: l10n.suspendBody,
      confirmLabel: l10n.confirmSuspend,
      isDestructive: true,
      fields: [(label: l10n.reasonOptional, hint: '', initial: '')],
      extra: (context, changed) => OutlinedButton.icon(
        icon: const Icon(Icons.event),
        label: Text('${l10n.suspendUntilLabel}: ${context.formatDate(until)}'),
        onPressed: () async {
          final now = DateTime.now();
          final picked = await showDatePicker(
            context: context,
            initialDate: until,
            firstDate: now.add(const Duration(days: 1)),
            lastDate: now.add(ManageUserUseCase.longestSuspension),
            helpText: l10n.chooseSuspensionDate,
          );
          if (picked == null) return;
          until = picked;
          changed();
        },
      ),
      answer: (texts) => (until: until, reason: texts.first),
    ),
  );
}

/// Why the account is deactivated, which may be empty, or null when the
/// administrator thought better of it.
Future<String?> showDeactivateDialog(BuildContext context) {
  final l10n = context.l10n;
  return _show(
    context,
    _FormDialog<String>(
      icon: Icons.block,
      title: l10n.deactivateTitle,
      message: l10n.deactivateBody,
      confirmLabel: l10n.confirmDeactivate,
      isDestructive: true,
      fields: [(label: l10n.reasonOptional, hint: '', initial: '')],
      answer: (texts) => texts.first,
    ),
  );
}

/// The role chosen and why, or null.
Future<({String role, String reason})?> showRoleDialog(
  BuildContext context,
  String current,
) {
  final l10n = context.l10n;
  var role = current;
  return _show(
    context,
    _FormDialog<({String role, String reason})>(
      icon: Icons.swap_horiz,
      title: l10n.changeRoleTitle,
      message: l10n.changeRoleBody,
      confirmLabel: l10n.confirmChangeRole,
      fields: [(label: l10n.reasonOptional, hint: '', initial: '')],
      extra: (context, changed) => FilterPills<String>(
        compact: true,
        filters: {
          for (final name in accountRoles) name: l10n.accountRoleName(name),
        },
        selected: role,
        onSelected: (chosen) {
          role = chosen;
          changed();
        },
      ),
      answer: (texts) => (role: role, reason: texts.first),
    ),
  );
}

/// What was typed to confirm, and why, or null.
Future<({String confirmation, String reason})?> showDeleteDialog(
  BuildContext context,
) {
  final l10n = context.l10n;
  return _show(
    context,
    _FormDialog<({String confirmation, String reason})>(
      icon: Icons.delete_outline,
      title: l10n.deleteAccountTitle,
      message: l10n.deleteAccountBody,
      confirmLabel: l10n.confirmDelete,
      isDestructive: true,
      fields: [
        (label: l10n.typeDeleteHint, hint: l10n.typeDeleteHint, initial: ''),
        (label: l10n.reasonOptional, hint: '', initial: ''),
      ],
      answer: (texts) => (confirmation: texts[0], reason: texts[1]),
    ),
  );
}
