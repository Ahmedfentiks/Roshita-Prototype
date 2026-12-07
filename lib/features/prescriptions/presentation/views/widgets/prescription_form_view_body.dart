import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/section_heading.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_text_field.dart';
import 'package:roshita/core/widgets/choice_pill.dart';
import 'package:roshita/core/widgets/date_field.dart';
import 'package:roshita/core/widgets/error_banner.dart';
import 'package:roshita/core/widgets/info_note.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/core/widgets/secondary_button.dart';
import 'package:roshita/core/widgets/step_indicator.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/flow_header.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription_draft.dart';
import 'package:roshita/features/prescriptions/presentation/manager/prescription_form/prescription_form_cubit.dart';
import 'package:roshita/features/prescriptions/presentation/views/helpers/prescription_labels.dart';
import 'package:roshita/features/prescriptions/presentation/views/widgets/prescription_items_editor.dart';
import 'package:roshita/features/prescriptions/presentation/views/prescription_form_view.dart';

/// The content of [PrescriptionFormView].
class PrescriptionFormViewBody extends StatefulWidget {
  const PrescriptionFormViewBody({
    super.key,
    required this.onCreated,
    required this.onBack,
    this.linkedPatient,
  });

  /// A patient a pharmacist found by ID or QR code. Their email and date of
  /// birth are then not asked for.
  final ({String id, String name})? linkedPatient;

  final ValueChanged<Prescription> onCreated;
  final VoidCallback onBack;

  @override
  State<PrescriptionFormViewBody> createState() =>
      _PrescriptionFormViewBodyState();
}

class _PrescriptionFormViewBodyState extends State<PrescriptionFormViewBody> {
  final _email = TextEditingController();
  final _doctor = TextEditingController();
  final _licence = TextEditingController();
  final _notes = TextEditingController();
  DateTime? _dateOfBirth;
  DateTime _date = DateUtils.dateOnly(DateTime.now());
  var _source = RecordedSource.paper;
  var _items = <PrescriptionItemDraft>[];

  @override
  void dispose() {
    for (final controller in [_email, _doctor, _licence, _notes]) {
      controller.dispose();
    }
    super.dispose();
  }

  void _changed([Object? _]) => context.read<PrescriptionFormCubit>().reset();

  void _submit() {
    final cubit = context.read<PrescriptionFormCubit>();
    cubit.record(
      PharmacistPrescriptionDraft(
        patientId: widget.linkedPatient?.id,
        patientEmail: _email.text,
        patientDateOfBirth: _dateOfBirth,
        prescriptionDate: _date,
        source: _source,
        doctorName: _doctor.text,
        doctorLicenceNumber: _licence.text,
        notes: _notes.text,
        items: _items,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final today = DateUtils.dateOnly(DateTime.now());

    Widget field(
      String label,
      TextEditingController controller, {
      String? hint,
      TextInputType? keyboardType,
      int maxLines = 1,
    }) => Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: AppTextField(
        label: label,
        hint: hint,
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        variant: AppTextFieldVariant.outlined,
        onChanged: _changed,
      ),
    );

    return BlocConsumer<PrescriptionFormCubit, SubmissionState>(
      listener: (context, state) {
        final created = context.read<PrescriptionFormCubit>().created;
        if (state is SubmissionSuccess && created != null) {
          widget.onCreated(created);
        }
      },
      builder: (context, state) => ScrollableContent(
        children: [
          ScreenHeader(
            title: l10n.recordPrescription,
            onBack: widget.onBack,
          ),
          const SizedBox(height: 12),
          StepIndicator(
            current: FlowStep.review.index,
            labels: [
              l10n.stepAccess,
              l10n.stepUpload,
              l10n.stepReview,
              l10n.stepReport,
            ],
          ),
          SectionHeading(
            l10n.patientDetails,
            top: 24,
            bottom: 12,
            primary: true,
            style: Styles.subtitleSemiBold,
          ),
          if (widget.linkedPatient case final linked?)
            InfoNote(text: l10n.linkedToPatient(linked.name, linked.id))
          else ...[
            field(
              l10n.patientEmail,
              _email,
              hint: l10n.emailHint,
              keyboardType: TextInputType.emailAddress,
            ),
            DateField(
              label: l10n.dateOfBirth,
              value: _dateOfBirth,
              firstDate: DateTime(today.year - 150),
              lastDate: today.subtract(const Duration(days: 1)),
              onChanged: (date) {
                setState(() => _dateOfBirth = date);
                _changed();
              },
            ),
            const SizedBox(height: 8),
            InfoNote(text: l10n.patientMatchNote),
          ],
          SectionHeading(
            l10n.prescribingDoctor,
            top: 24,
            bottom: 12,
            primary: true,
            style: Styles.subtitleSemiBold,
          ),
          field(l10n.doctorName, _doctor, hint: l10n.doctorNameHint),
          field(l10n.doctorLicenceOptional, _licence),
          Wrap(
            spacing: 8,
            children: [
              for (final source in RecordedSource.values)
                ChoicePill(
                  label: source == RecordedSource.paper
                      ? l10n.sourcePaper
                      : l10n.sourceElectronic,
                  selected: _source == source,
                  onTap: () {
                    setState(() => _source = source);
                    _changed();
                  },
                ),
            ],
          ),
          SectionHeading(
            l10n.prescriptionDate,
            top: 24,
            bottom: 12,
            primary: true,
            style: Styles.subtitleSemiBold,
          ),
          DateField(
            label: l10n.prescriptionDate,
            value: _date,
            firstDate: DateTime(today.year - 5, today.month, today.day),
            lastDate: today.add(const Duration(days: 1)),
            onChanged: (date) {
              setState(() => _date = date);
              _changed();
            },
          ),
          SectionHeading(
            l10n.medicationsInPrescription,
            top: 24,
            bottom: 12,
            primary: true,
            style: Styles.subtitleSemiBold,
          ),
          PrescriptionItemsEditor(
            items: _items,
            onChanged: (items) {
              setState(() => _items = items);
              _changed();
            },
          ),
          SectionHeading(
            l10n.notesLabel,
            top: 24,
            bottom: 12,
            primary: true,
            style: Styles.subtitleSemiBold,
          ),
          field(l10n.notesLabel, _notes, maxLines: 3),
          if (state is SubmissionFailure) ...[
            ErrorBanner(
              message: l10n.prescriptionFailureMessage(state.failure),
            ),
            const SizedBox(height: 10),
          ],
          PrimaryButton(
            label: l10n.saveAndCheck,
            isLoading: state is SubmissionLoading,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}
