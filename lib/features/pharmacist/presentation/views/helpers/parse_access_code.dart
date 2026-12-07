import 'package:roshita/features/prescriptions/domain/helpers/prescription_rules.dart';

/// Access codes are 12 letters and digits; claim codes are longer.
String? parseAccessCode(String text) {
  final code = PrescriptionRules.normalizeCode(text);
  final valid = RegExp(r'^[A-Z0-9]{8,20}$').hasMatch(code);
  return valid ? code : null;
}
