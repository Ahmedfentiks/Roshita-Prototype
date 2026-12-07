import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/app_text_field.dart';
import 'package:roshita/core/widgets/error_banner.dart';
import 'package:roshita/core/widgets/info_note.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/core/widgets/secondary_button.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/flow_header.dart';
import 'package:roshita/features/prescriptions/presentation/manager/open_prescription/open_prescription_cubit.dart';
import 'package:roshita/features/prescriptions/presentation/views/helpers/prescription_labels.dart';

/// The content of [OpenPrescriptionView].
class OpenPrescriptionViewBody extends StatefulWidget {
  const OpenPrescriptionViewBody({super.key});

  @override
  State<OpenPrescriptionViewBody> createState() =>
      _OpenPrescriptionViewBodyState();
}

class _OpenPrescriptionViewBodyState extends State<OpenPrescriptionViewBody> {
  final _code = TextEditingController();

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  void _open() => context.read<OpenPrescriptionCubit>().open(_code.text);

  Future<void> _scan() async {
    final code = await context.push<String>(PharmacistRoutes.scanCodePath);
    if (code == null || !mounted) return;
    _code.text = code;
    _open();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocConsumer<OpenPrescriptionCubit, SubmissionState>(
      listener: (context, state) {
        final opened = context.read<OpenPrescriptionCubit>().opened;
        if (state is SubmissionSuccess && opened != null) {
          context.pushReplacement(PharmacistRoutes.prescriptionPath(opened.id));
        }
      },
      builder: (context, state) => ScrollableContent(
        children: [
          FlowHeader(
            title: l10n.openPrescription,
            onBack: () => context.popOrGo(PharmacistRoutes.homePath),
          ),
          const SizedBox(height: 16),
          InfoNote(text: l10n.openPrescriptionBody),
          const SizedBox(height: 20),
          AppTextField(
            label: l10n.accessCode,
            hint: 'K7M3 QX9T B2HP',
            controller: _code,
            prefixIcon: Icons.tag,
            textInputAction: TextInputAction.go,
            onChanged: (_) => context.read<OpenPrescriptionCubit>().reset(),
            onSubmitted: (_) => _open(),
          ),
          const SizedBox(height: 16),
          if (state is SubmissionFailure) ...[
            ErrorBanner(
              message: l10n.prescriptionFailureMessage(state.failure),
            ),
            const SizedBox(height: 10),
          ],
          PrimaryButton(
            label: l10n.openPrescription,
            isLoading: state is SubmissionLoading,
            onPressed: _open,
          ),
          const SizedBox(height: 12),
          SecondaryButton(
            label: l10n.scanAccessCode,
            leadingIcon: Icons.qr_code_scanner,
            onPressed: _scan,
          ),
        ],
      ),
    );
  }
}
