/// A patient's code is a bare ID. Links and sentences are something else.
String? parsePatientCode(String text) {
  final value = text.trim();
  return RegExp(r'^[A-Za-z0-9\-]{3,128}$').hasMatch(value) ? value : null;
}
