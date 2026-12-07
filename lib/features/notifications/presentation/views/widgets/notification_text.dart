import 'package:flutter/material.dart';
import 'package:roshita/features/notifications/domain/entities/app_notification.dart';
import 'package:roshita/l10n/app_localizations.dart';

/// The picture and the words for one notification.
({IconData icon, String title, String body}) describeNotification(
  AppLocalizations l10n,
  AppNotification notification,
) {
  /// The sender's name, or [fallback] when the server gives none.
  String named(String fallback) {
    final name = notification.actorName.trim();
    return name.isEmpty ? fallback : name;
  }

  final drugs = _drugList(l10n, notification.drugNames);
  String drugAt(int index) => notification.drugNames.length > index
      ? notification.drugNames[index]
      : l10n.aMedication;

  return switch (notification.type) {
    NotificationType.pharmacistRequest => (
      icon: Icons.verified_user_outlined,
      title: l10n.accessRequestTitle,
      body: l10n.accessRequestSummary(named(l10n.aPharmacist)),
    ),
    NotificationType.accessGranted => (
      icon: Icons.lock_open_outlined,
      title: l10n.accessGranted,
      body: l10n.accessGrantedSummary(named(l10n.aPatient)),
    ),
    NotificationType.recordedPrescription => (
      icon: Icons.note_add_outlined,
      title: l10n.recordedPrescriptionTitle,
      body: l10n.recordedPrescriptionSummary(named(l10n.aDoctor)),
    ),
    NotificationType.dispensed => (
      icon: Icons.medication_outlined,
      title: l10n.dispensedTitle,
      body: l10n.dispensedSummary(named(l10n.aPharmacist), drugs),
    ),
    NotificationType.prescriptionCancelled => (
      icon: Icons.cancel_outlined,
      title: l10n.prescriptionCancelledTitle,
      body: l10n.prescriptionCancelledSummary(drugs),
    ),
    NotificationType.prescriptionAdded => (
      icon: Icons.assignment,
      title: l10n.newPrescriptionTitle,
      body: l10n.prescriptionAddedSummary,
    ),
    NotificationType.accessRejected => (
      icon: Icons.block_outlined,
      title: l10n.accessRejectedTitle,
      body: l10n.accessRejectedSummary,
    ),
    NotificationType.accessRevoked => (
      icon: Icons.lock_outline,
      title: l10n.accessRevokedTitle,
      body: l10n.accessRevokedSummary,
    ),
    NotificationType.announcement => (
      icon: Icons.campaign_outlined,
      title: notification.title,
      body: notification.body,
    ),
  };
}

/// Two names at most, then how many more there are.
String _drugList(AppLocalizations l10n, List<String> names) {
  if (names.isEmpty) return l10n.aMedication;
  final comma = l10n.localeName.startsWith('ar') ? '، ' : ', ';
  final first = names.take(2).join(comma);
  return names.length > 2 ? '$first +${names.length - 2}' : first;
}
