import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/admin/domain/entities/admin_failure.dart';
import 'package:roshita/features/admin/domain/entities/announcement.dart';
import 'package:roshita/features/admin/domain/repos/announcements_repo/announcements_repo.dart';

class SendAnnouncementUseCase {
  const SendAnnouncementUseCase({required this.announcementsRepo});

  /// The longest the server takes.
  static const maxTitle = 100;
  static const maxBody = 500;
  static const maxRecipients = 500;

  final AnnouncementsRepo announcementsRepo;

  /// Null when the words are fit to send.
  AdminError? check(
    String title,
    String body, {
    String audience = 'All',
    List<String> userIds = const [],
  }) {
    if (audience == selectedAudience) {
      if (userIds.isEmpty) return AdminError.noRecipients;
      if (userIds.length > maxRecipients) return AdminError.tooManyRecipients;
    }
    if (title.trim().isEmpty || body.trim().isEmpty) {
      return AdminError.announcementIncomplete;
    }
    if (title.trim().length > maxTitle || body.trim().length > maxBody) {
      return AdminError.noteTooLong;
    }
    return null;
  }

  Future<Either<Failure, Announcement>> call({
    required String audience,
    required String title,
    required String body,
    required String key,
    List<String> userIds = const [],
  }) async {
    final problem = check(title, body, audience: audience, userIds: userIds);
    if (problem != null) {
      return left(AdminFailure(problem));
    }
    return announcementsRepo.send(
      audience: audience,
      title: title.trim(),
      body: body.trim(),
      key: key,
      userIds: userIds,
    );
  }
}
