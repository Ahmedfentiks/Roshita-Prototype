import 'package:equatable/equatable.dart';

/// A dose the patient said they took, and when they said it.
class TakenDose extends Equatable {
  const TakenDose({
    required this.reminderId,
    required this.medication,
    required this.takenAt,
    this.dose = '',
  });

  final String reminderId;

  /// Kept with it, since the reminder may be deleted later.
  final String medication;
  final String dose;
  final DateTime takenAt;

  @override
  List<Object?> get props => [reminderId, medication, dose, takenAt];
}
