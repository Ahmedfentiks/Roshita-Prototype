import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/errors/guard.dart';
import 'package:roshita/features/admin/data/datasource/remote/announcements_remote.dart';
import 'package:roshita/features/admin/domain/entities/announcement.dart';
import 'package:roshita/features/admin/domain/entities/result_page.dart';
import 'package:roshita/features/admin/domain/repos/announcements_repo/announcements_repo.dart';

class AnnouncementsRepoImpl implements AnnouncementsRepo {
  const AnnouncementsRepoImpl({required this.announcementsRemote});

  final AnnouncementsRemote announcementsRemote;

  @override
  Future<Either<Failure, ResultPage<Announcement>>> getHistory(int page) =>
      guard(() => announcementsRemote.fetchHistory(page));

  @override
  Future<Either<Failure, AnnouncementDelivery>> getDelivery(String id) =>
      guard(() => announcementsRemote.fetchDelivery(id));

  @override
  Future<Either<Failure, Announcement>> send({
    required String audience,
    required String title,
    required String body,
    required String key,
    List<String> userIds = const [],
  }) => guard(
    () => announcementsRemote.send(
      audience: audience,
      title: title,
      body: body,
      key: key,
      userIds: userIds,
    ),
  );
}
