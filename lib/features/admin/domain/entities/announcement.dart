import 'package:equatable/equatable.dart';

/// Who an announcement goes to, by the server's names.
const announcementAudiences = [
  'All',
  'Patients',
  'Pharmacists',
  selectedAudience,
];

/// Only the accounts the administrator ticked.
const selectedAudience = 'Selected';

/// A message an administrator sent to the accounts of an audience.
class Announcement extends Equatable {
  const Announcement({
    required this.id,
    required this.audience,
    required this.title,
    required this.body,
    required this.sentByName,
    required this.createdAt,
    required this.recipientCount,
    this.skippedCount = 0,
    this.alreadySent = false,
  });

  final String id;
  final String audience;
  final String title;
  final String body;
  final String sentByName;
  final DateTime createdAt;
  final int recipientCount;
  final int skippedCount;

  /// The server had this one already, so nobody was told twice.
  final bool alreadySent;

  @override
  List<Object?> get props => [
    id,
    audience,
    title,
    body,
    sentByName,
    createdAt,
    recipientCount,
    skippedCount,
    alreadySent,
  ];
}

/// An announcement with how its delivery went.
class AnnouncementDelivery extends Equatable {
  const AnnouncementDelivery({
    required this.announcement,
    this.read = 0,
    this.sent = 0,
    this.pending = 0,
    this.noDevices = 0,
    this.failed = 0,
  });

  final Announcement announcement;
  final int read;

  /// Pushed to a phone. The rest find it in their inbox.
  final int sent;
  final int pending;
  final int noDevices;
  final int failed;

  @override
  List<Object?> get props => [
    announcement,
    read,
    sent,
    pending,
    noDevices,
    failed,
  ];
}
