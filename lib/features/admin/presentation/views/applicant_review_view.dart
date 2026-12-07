import 'package:flutter/material.dart';
import 'package:roshita/features/admin/domain/usecases/review_applicant_use_case.dart';
import 'package:roshita/features/admin/presentation/views/widgets/applicant_review_view_body.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/features/admin/domain/entities/licence_applicant.dart';
import 'package:roshita/features/admin/presentation/views/widgets/admin_record_page.dart';

/// One application, with the answers an administrator can give.
class ApplicantReviewView extends StatelessWidget {
  const ApplicantReviewView({super.key, required this.review});

  final ReviewApplicantUseCase review;

  @override
  Widget build(BuildContext context) {
    return AdminRecordPage<LicenceApplicant>(
      title: context.l10n.reviewApplicant,
      builder: (applicant) =>
          ApplicantReviewViewBody(applicant: applicant, review: review),
    );
  }
}
