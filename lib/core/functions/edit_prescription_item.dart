import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/features/medications/presentation/manager/drug_search/drug_search_cubit.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription_draft.dart';
import 'package:roshita/features/prescriptions/presentation/views/prescription_item_form_view.dart';

/// Opens the form for one medication and gives back what was entered.
Future<PrescriptionItemDraft?> editPrescriptionItem(
  BuildContext context, {
  PrescriptionItemDraft? initial,
}) => Navigator.of(context).push<PrescriptionItemDraft>(
  MaterialPageRoute(
    builder: (_) => BlocProvider(
      create: (_) => DrugSearchCubit(drugCatalogRepo: getIt()),
      child: PrescriptionItemFormView(initial: initial),
    ),
  ),
);
