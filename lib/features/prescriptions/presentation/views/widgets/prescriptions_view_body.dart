import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/routes.dart';
import 'package:roshita/core/widgets/search_button.dart';
import 'package:roshita/features/search/domain/entities/search_scope.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/load_state_view.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/prescriptions/presentation/views/widgets/prescription_list.dart';

/// The content of [PrescriptionsView].
class PrescriptionsViewBody extends StatelessWidget {
  const PrescriptionsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ScrollableContent(
      onRefresh: context.read<LoadCubit<List<Prescription>>>().load,
      children: [
        ScreenHeader(
          title: context.l10n.prescriptionsTitle,
          trailing: SearchButton(
            onPressed: () => context.push(
              AppRouter.searchPath,
              extra: SearchScope.prescriptions,
            ),
          ),
        ),
        const SizedBox(height: 8),
        LoadStateView<List<Prescription>>(
          builder: (_, prescriptions) =>
              PrescriptionList(prescriptions: prescriptions),
        ),
      ],
    );
  }
}
