part of 'profile_setup_cubit.dart';

enum ProfileStep { aboutYou, conditions, allergies }

enum ProfileSetupStatus { loading, loadFailed, editing, saving, saved, failure }

class ProfileSetupState extends Equatable {
  const ProfileSetupState({
    required this.step,
    required this.isEditing,
    this.profile = const MedicalProfile(),
    this.status = ProfileSetupStatus.loading,
    this.failure,
  });

  final ProfileStep step;

  /// Whether a single section of a finished profile is being changed.
  final bool isEditing;
  final MedicalProfile profile;
  final ProfileSetupStatus status;

  /// Why loading or saving failed.
  final Failure? failure;

  bool get canContinue =>
      status != ProfileSetupStatus.loading &&
      status != ProfileSetupStatus.loadFailed &&
      status != ProfileSetupStatus.saving &&
      (step != ProfileStep.aboutYou || profile.hasRequiredBasics);

  ProfileSetupState copyWith({
    ProfileStep? step,
    MedicalProfile? profile,
    ProfileSetupStatus? status,
    Failure? failure,
  }) {
    return ProfileSetupState(
      step: step ?? this.step,
      isEditing: isEditing,
      profile: profile ?? this.profile,
      status: status ?? this.status,
      failure: failure,
    );
  }

  @override
  List<Object?> get props => [step, isEditing, profile, status, failure];
}
