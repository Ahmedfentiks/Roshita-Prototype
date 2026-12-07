import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/loading_placeholder.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/load_state_view.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/dispense_form.dart';

/// The content of [DispenseView].
class DispenseViewBody extends StatelessWidget {
  const DispenseViewBody({
    super.key,
    required this.onDone,
    required this.onBack,
  });

  final VoidCallback onDone;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return ScrollableContent(
      children: [
        ScreenHeader(title: context.l10n.dispense, onBack: onBack),
        const SizedBox(height: 20),
        LoadStateView<Prescription>(
          shape: LoadingShape.detail,
          builder: (context, prescription) =>
              DispenseForm(prescription: prescription, onDone: onDone),
        ),
      ],
    );
  }
}
