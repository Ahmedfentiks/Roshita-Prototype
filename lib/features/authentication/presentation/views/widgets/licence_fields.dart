import 'package:flutter/material.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/app_text_field.dart';

/// The licence number a pharmacist registers with. An administrator checks it
/// before the account can log in.
class LicenceFields extends StatelessWidget {
  const LicenceFields({
    super.key,
    required this.licenceId,
    required this.onChanged,
  });

  final TextEditingController licenceId;

  /// Called while the licence number is typed.
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      label: context.l10n.pharmacistLicenceId,
      controller: licenceId,
      prefixIcon: Icons.badge_outlined,
      textInputAction: TextInputAction.next,
      onChanged: onChanged,
    );
  }
}
