import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/role_routes/admin_routes.dart';
import 'package:roshita/core/widgets/app_scaffold.dart';
import 'package:roshita/core/widgets/refresh_on_return.dart';
import 'package:roshita/features/admin/domain/entities/erasure_request.dart';
import 'package:roshita/features/admin/presentation/views/widgets/admin_theme.dart';
import 'package:roshita/features/admin/presentation/views/widgets/erasure_view_body.dart';

/// The requests to erase walk-in patients' details.
class ErasureView extends StatelessWidget {
  const ErasureView({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshOnReturn(
      path: AdminRoutes.erasuresPath,
      // A request erased on its own page is gone from the list.
      onReturn: context.read<LoadCubit<List<ErasureRequest>>>().load,
      child: const AdminTheme(child: AppScaffold(body: ErasureViewBody())),
    );
  }
}
