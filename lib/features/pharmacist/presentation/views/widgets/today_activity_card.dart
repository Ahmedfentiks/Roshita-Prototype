import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/loading_placeholder.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_activity.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/pharmacist_load_view.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/today_activity.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';

/// The server's figures for today, and what is still waiting.
class TodayActivityCard extends StatelessWidget {
  const TodayActivityCard({super.key, required this.onOpenPrescriptions});

  final VoidCallback onOpenPrescriptions;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final state = context.watch<LoadCubit<List<Prescription>>>().state;
    final recorded = state is LoadSuccess<List<Prescription>>
        ? state.data
        : null;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.todaysActivity,
            style: Styles.paragraphMedium.copyWith(color: colors.accent),
          ),
          PharmacistLoadView<DailyDashboard>(
            shape: LoadingShape.summary,
            builder: (context, day) => TodayActivity(day: day),
          ),
          // A count that could not be read is never shown as zero.
          if (recorded != null)
            TextButton(
              onPressed: onOpenPrescriptions,
              child: Text(
                l10n.toDispenseCount(
                  recorded.where((item) => item.canDispense).length,
                ),
                textAlign: TextAlign.center,
                style: Styles.captionMedium,
              ),
            ),
        ],
      ),
    );
  }
}
