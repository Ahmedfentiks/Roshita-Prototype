/// Pure input rules shared by the domain layer.
abstract class Validators {
  static final _email = RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$');
  static final _upper = RegExp('[A-Z]');
  static final _lower = RegExp('[a-z]');
  static final _digit = RegExp(r'\d');
  static final _symbol = RegExp('[^A-Za-z0-9]');

  static const minPasswordLength = 8;

  static bool isValidEmail(String value) => _email.hasMatch(value.trim());

  /// The server's rules: at least [minPasswordLength] characters with an
  /// uppercase letter, a lowercase letter, a digit and a symbol.
  static bool isStrongPassword(String value) =>
      value.length >= minPasswordLength &&
      _upper.hasMatch(value) &&
      _lower.hasMatch(value) &&
      _digit.hasMatch(value) &&
      _symbol.hasMatch(value);
}
