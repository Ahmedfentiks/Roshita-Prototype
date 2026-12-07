import 'package:flutter/material.dart';
import 'package:roshita/features/settings/presentation/views/widgets/professional_profile_view_body.dart';

/// A pharmacist's or doctor's identity, licence and the shared settings.
class ProfessionalProfileView extends StatelessWidget {
  const ProfessionalProfileView({super.key, this.onBack});

  /// Null where the tab has no back button.
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return ProfessionalProfileViewBody(onBack: onBack);
  }
}
