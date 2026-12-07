import 'package:flutter/material.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/app_text_field.dart';

/// Pops with the reason for cancelling.
class CancelPrescriptionDialog extends StatefulWidget {
  const CancelPrescriptionDialog({super.key});

  @override
  State<CancelPrescriptionDialog> createState() => _CancelDialogState();
}

class _CancelDialogState extends State<CancelPrescriptionDialog> {
  final _reason = TextEditingController();

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(l10n.cancelPrescription),
      content: AppTextField(
        hint: l10n.cancellationReasonHint,
        controller: _reason,
        maxLines: 3,
        maxLength: 500,
        variant: AppTextFieldVariant.outlined,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.close),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_reason.text),
          child: Text(l10n.cancelPrescription),
        ),
      ],
    );
  }
}
