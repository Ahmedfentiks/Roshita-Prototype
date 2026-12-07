import 'package:dartz/dartz.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/admin/domain/entities/announcement.dart';
import 'package:roshita/features/admin/domain/entities/result_page.dart';

abstract class AnnouncementsRepo {
  /// The newest first.
  Future<Either<Failure, ResultPage<Announcement>>> getHistory(int page);

  Future<Either<Failure, AnnouncementDelivery>> getDelivery(String id);

  /// Sends once for one [key]: sending again with it changes nothing.
  Future<Either<Failure, Announcement>> send({
    required String audience,
    required String title,
    required String body,
    required String key,

    /// For [selectedAudience] only.
    List<String> userIds,
  });
}
