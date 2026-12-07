import 'package:flutter/material.dart';
import 'package:roshita/features/admin/domain/usecases/erase_walk_in_use_case.dart';
import 'package:roshita/features/admin/presentation/views/widgets/erasure_detail_view_body.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/features/admin/domain/entities/erasure_request.dart';
import 'package:roshita/features/admin/presentation/views/widgets/admin_record_page.dart';

/// One request, and the erasing of it.
class ErasureDetailView extends StatelessWidget {
  const ErasureDetailView({super.key, required this.erase});

  final EraseWalkInUseCase erase;

  @override
  Widget build(BuildContext context) {
    return AdminRecordPage<ErasureRequest>(
      title: context.l10n.erasureRequestTitle,
      builder: (request) =>
          ErasureDetailViewBody(request: request, erase: erase),
    );
  }
}
