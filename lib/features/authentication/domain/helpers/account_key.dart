import 'package:roshita/features/authentication/domain/entities/app_user.dart';

extension AccountKey on AppUser {
  /// What things kept on the device for this account are stored under.
  String get deviceKey => id.isNotEmpty ? id : email;
}
