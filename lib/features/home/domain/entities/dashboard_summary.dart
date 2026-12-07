import 'package:equatable/equatable.dart';
import 'package:roshita/features/medication_reminders/domain/entities/reminder.dart';
import 'package:roshita/features/medication_reminders/domain/entities/taken_dose.dart';

/// Today at a glance: the reminders' doses, what was marked as taken, and the
/// prescriptions still current.
class DashboardSummary extends Equatable {
  const DashboardSummary({
    required this.takenDoses,
    required this.totalDoses,
    required this.activePrescriptions,
    required this.activeMedications,
    this.nextDose,
    this.lastTaken,
  });

  final int takenDoses;
  final int totalDoses;

  /// The first dose of today not yet marked as taken.
  final ScheduledDose? nextDose;

  /// The latest dose the patient marked as taken, whichever day it was.
  final TakenDose? lastTaken;
  final int activePrescriptions;
  final int activeMedications;

  String? get nextMedication => nextDose?.reminder.medication;

  DateTime? get nextDoseAt => nextDose?.at;

  double get progress => totalDoses == 0 ? 0 : takenDoses / totalDoses;

  @override
  List<Object?> get props => [
    takenDoses,
    totalDoses,
    nextDose,
    lastTaken,
    activePrescriptions,
    activeMedications,
  ];
}
