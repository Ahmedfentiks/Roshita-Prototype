import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_patient.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/lookup_patient_view_body.dart';

/// Finds a patient by the ID they give, or by their QR code.
class LookupPatientView extends StatelessWidget {
  const LookupPatientView({super.key, required this.recent});

  /// Read again on each return, so that it stays current.
  final List<FoundPatient> Function() recent;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(body: LookupPatientViewBody(recent: recent));
  }
}
