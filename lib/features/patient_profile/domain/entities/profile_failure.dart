import 'package:roshita/core/errors/failures.dart';

enum ProfileError { incompleteBasics, invalidDateOfBirth }

class ProfileFailure extends Failure {
  ProfileFailure(this.error) : super(error.name);

  final ProfileError error;
}
