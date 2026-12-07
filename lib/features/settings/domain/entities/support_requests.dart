import 'package:equatable/equatable.dart';
import 'package:roshita/core/errors/failures.dart';

enum IssueCategory { appCrash, login, missingInfo, other }

class ContactMessage extends Equatable {
  const ContactMessage({
    required this.name,
    required this.email,
    required this.subject,
    required this.body,
  });

  final String name;
  final String email;
  final String subject;
  final String body;

  @override
  List<Object?> get props => [name, email, subject, body];
}

class IssueReport extends Equatable {
  const IssueReport({required this.category, required this.description});

  final IssueCategory category;
  final String description;

  @override
  List<Object?> get props => [category, description];
}

enum SupportError { requiredFields, invalidEmail }

class SupportFailure extends Failure {
  SupportFailure(this.error) : super(error.name);

  final SupportError error;
}
