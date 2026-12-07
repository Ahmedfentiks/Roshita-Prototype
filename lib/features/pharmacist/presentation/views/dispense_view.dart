import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/dispense_view_body.dart';

/// Hands out some or all of each medication. The server refuses more than was
/// prescribed.
class DispenseView extends StatelessWidget {
  const DispenseView({super.key, required this.onDone, required this.onBack});

  final VoidCallback onDone;

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: DispenseViewBody(onDone: onDone, onBack: onBack),
    );
  }
}
