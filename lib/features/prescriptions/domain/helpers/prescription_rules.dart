import 'package:roshita/features/prescriptions/domain/entities/prescription_draft.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription_failure.dart';

/// The server's limits for what a prescription holds.
abstract class PrescriptionRules {
  static const maxItems = 50;
  static const maxDose = 100000.0;
  static const maxDurationDays = 3650;
  static const maxReasonLength = 500;
  static const maxAccessCodeLength = 20;

  static PrescriptionError? checkItems(List<PrescriptionItemDraft> items) {
    if (items.isEmpty) return PrescriptionError.noItems;
    if (items.length > maxItems) return PrescriptionError.tooManyItems;
    for (final item in items) {
      final error = checkItem(item);
      if (error != null) return error;
    }
    return null;
  }

  static PrescriptionError? checkItem(PrescriptionItemDraft item) {
    if (!item.isVerified && item.drugName.trim().isEmpty) {
      return PrescriptionError.missingDrugName;
    }
    final dose = item.dosageAmount;
    if (dose == null || dose <= 0 || dose > maxDose) {
      return PrescriptionError.invalidDose;
    }
    if (item.doseUnit.trim().isEmpty) return PrescriptionError.missingDoseUnit;
    if (item.frequency.trim().isEmpty) {
      return PrescriptionError.missingFrequency;
    }
    if (item.route.trim().isEmpty) return PrescriptionError.missingRoute;
    final days = item.durationDays;
    if (days != null && (days < 1 || days > maxDurationDays)) {
      return PrescriptionError.invalidDuration;
    }
    final quantity = item.quantity;
    if (quantity != null && (quantity <= 0 || quantity > maxDose)) {
      return PrescriptionError.invalidQuantity;
    }
    return null;
  }

  /// Not more than a day ahead, nor older than five years.
  static bool isAllowedDate(DateTime date, DateTime now) {
    final day = DateTime(date.year, date.month, date.day);
    final today = DateTime(now.year, now.month, now.day);
    return !day.isAfter(today.add(const Duration(days: 1))) &&
        !day.isBefore(DateTime(today.year - 5, today.month, today.day));
  }

  /// Access codes are printed in capitals and may be read out with spaces or
  /// dashes.
  static String normalizeCode(String code) =>
      code.toUpperCase().replaceAll(RegExp(r'[\s-]'), '');
}
