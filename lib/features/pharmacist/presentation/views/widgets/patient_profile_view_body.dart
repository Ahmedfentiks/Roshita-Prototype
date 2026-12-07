import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/loading_placeholder.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/patient_profile_header.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/underline_tabs.dart';
import 'package:roshita/core/utils/role_routes/pharmacist_routes.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/footer_scroll_view.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/pharmacist_load_view.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/patient_overview_section.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/patient_medications_section.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/patient_history_section.dart';

/// The content of [PatientProfileView].
class PatientProfileViewBody extends StatefulWidget {
  const PatientProfileViewBody({super.key, required this.patientId});

  final String patientId;

  @override
  State<PatientProfileViewBody> createState() => _PatientProfileViewBodyState();
}

class _PatientProfileViewBodyState extends State<PatientProfileViewBody> {
  var _section = _ProfileSection.overview;

  Future<void> _refresh(BuildContext context) => Future.wait([
    context.read<LoadCubit<SharedMedicalProfile>>().load(),
    context.read<LoadCubit<List<Prescription>>>().load(),
  ]);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    void back() => context.popOrGo(PharmacistRoutes.homePath);

    return BlocBuilder<
      LoadCubit<SharedMedicalProfile>,
      LoadState<SharedMedicalProfile>
    >(
      builder: (context, state) {
        if (state is! LoadSuccess<SharedMedicalProfile>) {
          return FooterScrollView(
            onRefresh: () => _refresh(context),
            // The server refuses once the patient ends the access.
            footer: [
              if (state is LoadFailure<SharedMedicalProfile>)
                PrimaryButton(
                  label: l10n.checkAccess,
                  onPressed: () => context.pushReplacement(
                    PharmacistRoutes.accessPath(widget.patientId),
                  ),
                ),
            ],
            children: [
              ScreenHeader(title: l10n.patientProfileTitle, onBack: back),
              PharmacistLoadView<SharedMedicalProfile>(
                shape: LoadingShape.detail,
                builder: (_, _) => const SizedBox.shrink(),
              ),
            ],
          );
        }
        return _buildProfile(context, state.data, back);
      },
    );
  }

  Widget _buildProfile(
    BuildContext context,
    SharedMedicalProfile profile,
    VoidCallback back,
  ) {
    final l10n = context.l10n;
    return FooterScrollView(
      onRefresh: () => _refresh(context),
      footer: [
        PrimaryButton(
          label: l10n.addPrescription,
          leadingIcon: Icons.add,
          onPressed: () => context.push(
            PharmacistRoutes.recordPath,
            extra: FoundPatient(
              patientId: profile.patientId,
              fullName: profile.fullName,
              access: PatientAccess.authorized,
            ),
          ),
        ),
      ],
      children: [
        ScreenHeader(title: l10n.patientProfileTitle, onBack: back),
        const SizedBox(height: 12),
        PatientProfileHeader(profile: profile),
        const SizedBox(height: 12),
        UnderlineTabs<_ProfileSection>(
          tabs: {
            _ProfileSection.overview: l10n.tabOverview,
            _ProfileSection.prescriptions: l10n.navPrescriptions,
            _ProfileSection.medications: l10n.tabMedications,
          },
          selected: _section,
          onSelected: (section) => setState(() => _section = section),
        ),
        const SizedBox(height: 16),
        switch (_section) {
          _ProfileSection.overview => PatientOverviewSection(profile: profile),
          _ => PharmacistLoadView<List<Prescription>>(
            builder: (context, prescriptions) =>
                _section == _ProfileSection.medications
                ? PatientMedicationsSection(prescriptions: prescriptions)
                : PatientHistorySection(prescriptions: prescriptions),
          ),
        },
      ],
    );
  }
}

enum _ProfileSection { overview, prescriptions, medications }
