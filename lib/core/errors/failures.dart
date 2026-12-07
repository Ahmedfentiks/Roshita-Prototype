import 'package:equatable/equatable.dart';
import 'package:roshita/core/utils/network/api_exception.dart';

abstract class Failure extends Equatable {
  const Failure(this.errMessage);

  /// Technical description, meant for logs. The UI shows localized copy.
  final String errMessage;

  @override
  List<Object?> get props => [errMessage];
}

class CacheFailure extends Failure {
  const CacheFailure(super.errMessage);
}

class UnexpectedFailure extends Failure {
  const UnexpectedFailure(super.errMessage);
}

/// The Roshita API refused a request or could not be reached.
class ServerFailure extends Failure {
  ServerFailure(this.kind, {this.statusCode, this.messages = const []})
    : super('$kind $statusCode ${messages.join(' ')}');

  factory ServerFailure.from(ApiException exception) => ServerFailure(
    exception.kind,
    statusCode: exception.statusCode,
    messages: exception.messages,
  );

  final ApiErrorKind kind;
  final int? statusCode;

  /// What the server explained, in English. Empty when it said nothing.
  final List<String> messages;

  @override
  List<Object?> get props => [kind, statusCode, messages];
}
