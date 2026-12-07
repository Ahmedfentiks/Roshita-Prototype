import 'package:equatable/equatable.dart';

enum Gender { male, female }

/// A condition or allergen of the server's catalogue.
class CatalogEntry extends Equatable {
  const CatalogEntry({
    required this.id,
    required this.name,
    this.nameAr,
    this.category,
  });

  final String id;

  /// In English.
  final String name;
  final String? nameAr;
  final String? category;

  @override
  List<Object?> get props => [id, name, nameAr, category];
}

/// A medical condition on the patient's record: chosen from the catalogue, or
/// typed in when it is not there.
class ProfileCondition extends Equatable {
  const ProfileCondition({required this.name, this.id, this.catalogId});

  /// Empty until it is saved.
  final String? id;

  /// Null for a condition the patient typed in.
  final String? catalogId;
  final String name;

  bool get isCustom => catalogId == null;

  /// The same condition, saved or not.
  bool sameAs(ProfileCondition other) => catalogId != null
      ? catalogId == other.catalogId
      : other.catalogId == null &&
            name.trim().toLowerCase() == other.name.trim().toLowerCase();

  @override
  List<Object?> get props => [id, catalogId, name];
}

/// An allergy on the patient's record, from the catalogue or as reported.
class ProfileAllergy extends Equatable {
  const ProfileAllergy({required this.name, this.id, this.catalogId});

  final String? id;
  final String? catalogId;
  final String name;

  bool sameAs(ProfileAllergy other) => catalogId != null
      ? catalogId == other.catalogId
      : other.catalogId == null &&
            name.trim().toLowerCase() == other.name.trim().toLowerCase();

  @override
  List<Object?> get props => [id, catalogId, name];
}

class MedicalProfile extends Equatable {
  const MedicalProfile({
    this.dateOfBirth,
    this.gender,
    this.isPregnant,
    this.conditions = const [],
    this.allergies = const [],
  });

  /// The server takes ages up to this.
  static const maxAge = 150;

  final DateTime? dateOfBirth;
  final Gender? gender;

  /// Only asked of female patients. Unknown means the pregnancy check cannot
  /// be completed.
  final bool? isPregnant;
  final List<ProfileCondition> conditions;
  final List<ProfileAllergy> allergies;

  /// Whole years on [today].
  int? ageOn(DateTime today) {
    final born = dateOfBirth;
    if (born == null) return null;
    var age = today.year - born.year;
    if (today.month < born.month ||
        (today.month == born.month && today.day < born.day)) {
      age--;
    }
    return age;
  }

  int? get age => ageOn(DateTime.now());

  bool get hasRequiredBasics =>
      dateOfBirth != null &&
      gender != null &&
      (gender != Gender.female || isPregnant != null);

  MedicalProfile copyWith({
    DateTime? dateOfBirth,
    Gender? gender,
    bool? Function()? isPregnant,
    List<ProfileCondition>? conditions,
    List<ProfileAllergy>? allergies,
  }) {
    return MedicalProfile(
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,
      isPregnant: isPregnant == null ? this.isPregnant : isPregnant(),
      conditions: conditions ?? this.conditions,
      allergies: allergies ?? this.allergies,
    );
  }

  @override
  List<Object?> get props => [
    dateOfBirth,
    gender,
    isPregnant,
    conditions,
    allergies,
  ];
}
