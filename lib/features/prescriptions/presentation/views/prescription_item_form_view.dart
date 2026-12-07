import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription_draft.dart';
import 'package:roshita/features/prescriptions/presentation/views/widgets/prescription_item_form_view_body.dart';

/// One medication of a new prescription. The drug is chosen from DrugBank
/// when it can be, since only those can be checked for interactions.
class PrescriptionItemFormView extends StatelessWidget {
  const PrescriptionItemFormView({super.key, this.initial});

  final PrescriptionItemDraft? initial;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(body: PrescriptionItemFormViewBody(initial: initial));
  }
}
