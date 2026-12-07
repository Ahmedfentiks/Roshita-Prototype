import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/app_text_field.dart';
import 'package:roshita/core/widgets/error_banner.dart';
import 'package:roshita/core/widgets/info_note.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/prescriptions/presentation/manager/prescription_action/prescription_action_cubit.dart';
import 'package:roshita/features/prescriptions/presentation/views/helpers/prescription_labels.dart';

class DispenseForm extends StatefulWidget {
  const DispenseForm({
    super.key,
    required this.prescription,
    required this.onDone,
  });

  final Prescription prescription;
  final VoidCallback onDone;

  @override
  State<DispenseForm> createState() => _DispenseFormState();
}

class _DispenseFormState extends State<DispenseForm> {
  late final Map<String, TextEditingController> _quantities = {
    for (final item in widget.prescription.items)
      if (item.canDispense)
        item.id: TextEditingController(
          text: item.remainingQuantity == null
              ? ''
              : formatAmount(item.remainingQuantity!),
        ),
  };
  final _notes = TextEditingController();

  @override
  void dispose() {
    for (final controller in _quantities.values) {
      controller.dispose();
    }
    _notes.dispose();
    super.dispose();
  }

  void _submit() =>
      context.read<PrescriptionActionCubit>().dispense(widget.prescription, {
        for (final MapEntry(:key, :value) in _quantities.entries)
          key: double.tryParse(value.text.trim().replaceAll(',', '.')) ?? 0,
      }, notes: _notes.text);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    return BlocConsumer<PrescriptionActionCubit, SubmissionState>(
      listener: (context, state) {
        if (state is SubmissionSuccess) {
          context.showMessage(l10n.dispensed);
          widget.onDone();
        }
      },
      builder: (context, state) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InfoNote(text: l10n.dispenseNote),
          const SizedBox(height: 16),
          for (final item in widget.prescription.items)
            if (_quantities[item.id] case final controller?)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.fullName,
                        style: Styles.paragraphMedium.copyWith(
                          color: colors.textPrimary,
                        ),
                      ),
                      if (l10n.itemQuantity(item) case final left?)
                        Text(
                          left,
                          style: Styles.smallParagraphRegular.copyWith(
                            color: colors.textMuted,
                          ),
                        ),
                      const SizedBox(height: 8),
                      AppTextField(
                        label: l10n.quantityToDispense(item.quantityUnit ?? ''),
                        controller: controller,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        variant: AppTextFieldVariant.outlined,
                        onChanged: (_) =>
                            context.read<PrescriptionActionCubit>().reset(),
                      ),
                    ],
                  ),
                ),
              ),
          const SizedBox(height: 8),
          AppTextField(
            label: l10n.notesLabel,
            controller: _notes,
            maxLines: 2,
            variant: AppTextFieldVariant.outlined,
          ),
          const SizedBox(height: 16),
          if (state is SubmissionFailure) ...[
            ErrorBanner(
              message: l10n.prescriptionFailureMessage(state.failure),
            ),
            const SizedBox(height: 10),
          ],
          PrimaryButton(
            label: l10n.dispense,
            isLoading: state is SubmissionLoading,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}
