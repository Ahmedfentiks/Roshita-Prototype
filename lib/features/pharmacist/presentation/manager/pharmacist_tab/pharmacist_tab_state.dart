part of 'pharmacist_tab_cubit.dart';

enum PharmacistTab { home, patients, prescriptions, profile }

/// Asks an open shell to show [tab]. Each instance is a new request, so it
/// must not be a constant.
class PharmacistTabRequest {
  PharmacistTabRequest(this.tab);

  final PharmacistTab tab;
}
