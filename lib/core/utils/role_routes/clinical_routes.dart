import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/features/drug_safety/domain/entities/safety_analysis.dart';
import 'package:roshita/features/drug_safety/domain/repos/safety_analysis_repo.dart';
import 'package:roshita/features/drug_safety/presentation/views/safety_analysis_view.dart';
import 'package:roshita/features/pharmacist/presentation/views/dispense_view.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/prescriptions/domain/repos/prescriptions_repo.dart';
import 'package:roshita/features/prescriptions/presentation/manager/prescription_action/prescription_action_cubit.dart';
import 'package:roshita/features/prescriptions/presentation/views/clinical_prescription_view.dart';

/// The prescription screens of a professional, under their own prefix so that
/// the router keeps every role in its area.
class ClinicalRoutes {
  const ClinicalRoutes(
    this.prefix, {
    required this.homePath,
    this.dispenses = false,
    this.showsSafety = true,
    this.dispensedPath,
  });

  /// False where a role has a safety report of its own at [safetyPath].
  final bool showsSafety;

  /// Where dispensing leads. Without it, back to the prescription.
  final String Function(String id)? dispensedPath;

  /// Such as `/pharmacist/`.
  final String prefix;
  final String homePath;

  /// Whether this role hands out medications. Only pharmacists do.
  final bool dispenses;

  String prescriptionPath(String id) => '${prefix}prescriptions/$id';
  String safetyPath(String id) => '${prescriptionPath(id)}/safety';
  String dispensePath(String id) => '${prescriptionPath(id)}/dispense';

  /// go_router gives one page key to every address of a route pattern, so the
  /// address is part of the key.
  static Key screenKey(GoRouterState state) =>
      ValueKey('${state.pageKey.value} ${state.uri}');

  static LoadCubit<Prescription> _prescription(String id) =>
      LoadCubit<Prescription>(
        loader: () => getIt<PrescriptionsRepo>().getPrescription(id),
      )..load();

  List<RouteBase> get routes => [
    GoRoute(
      path: prescriptionPath(':prescriptionId'),
      builder: (context, state) {
        final id = state.pathParameters['prescriptionId']!;
        return MultiBlocProvider(
          key: screenKey(state),
          providers: [
            BlocProvider(create: (_) => _prescription(id)),
            BlocProvider(
              create: (_) => LoadCubit<List<DispensingRecord>>(
                loader: () => getIt<PrescriptionsRepo>().getDispensings(id),
              )..load(),
            ),
            BlocProvider(
              create: (_) => PrescriptionActionCubit(
                dispenseUseCase: getIt(),
                cancelPrescriptionUseCase: getIt(),
              ),
            ),
          ],
          child: Builder(
            builder: (context) => ClinicalPrescriptionView(
              onBack: () => context.popOrGo(homePath),
              onSafety: () => context.push(safetyPath(id)),
              onDispense: dispenses
                  ? () async {
                      await context.push(dispensePath(id));
                      if (!context.mounted) return;
                      await context.read<LoadCubit<Prescription>>().load();
                      if (context.mounted) {
                        await context
                            .read<LoadCubit<List<DispensingRecord>>>()
                            .load();
                      }
                    }
                  : null,
            ),
          ),
        );
      },
    ),
    if (showsSafety)
      GoRoute(
        path: safetyPath(':prescriptionId'),
        builder: (context, state) {
          final id = state.pathParameters['prescriptionId']!;
          return BlocProvider(
            key: screenKey(state),
            create: (_) => LoadCubit<SafetyAnalysis>(
              loader: () => getIt<SafetyAnalysisRepo>().analyze(id),
            )..load(),
            child: Builder(
              builder: (context) => SafetyAnalysisView(
                onBack: () => context.popOrGo(prescriptionPath(id)),
              ),
            ),
          );
        },
      ),
    if (dispenses)
      GoRoute(
        path: dispensePath(':prescriptionId'),
        builder: (context, state) {
          final id = state.pathParameters['prescriptionId']!;
          return MultiBlocProvider(
            key: screenKey(state),
            providers: [
              BlocProvider(create: (_) => _prescription(id)),
              BlocProvider(
                create: (_) => PrescriptionActionCubit(
                  dispenseUseCase: getIt(),
                  cancelPrescriptionUseCase: getIt(),
                ),
              ),
            ],
            child: Builder(
              builder: (context) => DispenseView(
                onBack: () => context.popOrGo(prescriptionPath(id)),
                onDone: () => dispensedPath == null
                    ? context.popOrGo(prescriptionPath(id))
                    : context.pushReplacement(dispensedPath!(id)),
              ),
            ),
          );
        },
      ),
  ];
}
