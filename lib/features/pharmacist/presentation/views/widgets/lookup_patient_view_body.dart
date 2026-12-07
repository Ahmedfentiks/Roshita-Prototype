import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/functions/show_app_dialog.dart';
import 'package:roshita/core/widgets/app_dialog.dart';
import 'package:roshita/core/widgets/app_text_field.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/core/widgets/secondary_button.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';
import 'package:roshita/features/pharmacist/presentation/manager/find_patient/find_patient_cubit.dart';
import 'package:roshita/features/pharmacist/presentation/manager/request_access/request_access_cubit.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/find_patient_result.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/recent_lookup_chips.dart';

/// The content of [LookupPatientView].
class LookupPatientViewBody extends StatefulWidget {
  const LookupPatientViewBody({super.key, required this.recent});

  /// Read again on each return, so that it stays current.
  final List<FoundPatient> Function() recent;

  @override
  State<LookupPatientViewBody> createState() => _LookupPatientViewBodyState();
}

class _LookupPatientViewBodyState extends State<LookupPatientViewBody> {
  final _id = TextEditingController();

  @override
  void dispose() {
    _id.dispose();
    super.dispose();
  }

  void _find() {
    FocusScope.of(context).unfocus();
    context.read<RequestAccessCubit>().reset();
    context.read<FindPatientCubit>().byId(_id.text);
  }

  Future<void> _scan() async {
    final cubit = context.read<FindPatientCubit>();
    final requests = context.read<RequestAccessCubit>();
    final payload = await context.push<String>(
      PharmacistRoutes.scanPatientPath,
    );
    if (payload == null || cubit.isClosed) return;
    requests.reset();
    await cubit.byQr(payload);
  }

  Future<void> _open(String patientId) async {
    final cubit = context.read<FindPatientCubit>();
    await context.push(PharmacistRoutes.accessPath(patientId));
    if (!mounted) return;
    // The access may have changed there.
    if (cubit.found?.patientId == patientId) await cubit.byId(patientId);
    if (mounted) setState(() {});
  }

  void _requestSent(BuildContext context) {
    context.read<FindPatientCubit>().markRequested();
    setState(() {});
    showAppDialog<void>(
      context,
      dialog: AppDialog(
        icon: CircleAvatar(
          radius: 28,
          backgroundColor: context.colors.tint,
          child: Icon(
            Icons.check,
            size: 32,
            color: context.statusColors(StatusTone.safe).solid,
          ),
        ),
        title: context.l10n.requestSentTitle,
        message: context.l10n.requestSentBody,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final recent = widget.recent();

    return BlocListener<RequestAccessCubit, SubmissionState>(
      listener: (context, state) {
        if (state is SubmissionSuccess) _requestSent(context);
      },
      child: ScrollableContent(
        children: [
          ScreenHeader(
            title: l10n.findPatient,
            onBack: () => context.popOrGo(PharmacistRoutes.homePath),
          ),
          const SizedBox(height: 16),
          AppTextField(
            hint: l10n.enterPatientId,
            controller: _id,
            prefixIcon: Icons.search,
            variant: AppTextFieldVariant.pill,
            textInputAction: TextInputAction.search,
            onChanged: (_) => context.read<FindPatientCubit>().reset(),
            onSubmitted: (_) => _find(),
            suffix: IconButton(
              tooltip: l10n.search,
              onPressed: _find,
              icon: const Icon(Icons.arrow_forward),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.patientIdHint,
            style: Styles.caption.copyWith(color: context.colors.textMuted),
          ),
          const SizedBox(height: 12),
          SecondaryButton(
            label: l10n.scanPatientQr,
            leadingIcon: Icons.qr_code_scanner,
            onPressed: _scan,
          ),
          const SizedBox(height: 12),
          FindPatientResult(onOpen: _open),
          if (recent.isNotEmpty)
            RecentLookupChips(patients: recent, onSelected: _open),
        ],
      ),
    );
  }
}
