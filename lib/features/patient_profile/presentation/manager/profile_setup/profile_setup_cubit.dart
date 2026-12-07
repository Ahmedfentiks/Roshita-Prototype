import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/features/patient_profile/domain/entities/medical_profile.dart';
import 'package:roshita/features/patient_profile/domain/repos/patient_profile_repo/patient_profile_repo.dart';
import 'package:roshita/features/patient_profile/domain/usecases/save_profile_use_case.dart';
import 'package:equatable/equatable.dart';
part 'profile_setup_state.dart';

class ProfileSetupCubit extends Cubit<ProfileSetupState> {
  ProfileSetupCubit({
    required this.patientProfileRepo,
    required this.saveProfileUseCase,
    ProfileStep? editStep,
  }) : super(
         ProfileSetupState(
           step: editStep ?? ProfileStep.aboutYou,
           isEditing: editStep != null,
         ),
       );

  final PatientProfileRepo patientProfileRepo;
  final SaveProfileUseCase saveProfileUseCase;

  Future<Either<Failure, List<CatalogEntry>>> searchConditions(String query) =>
      patientProfileRepo.searchConditions(query);

  Future<Either<Failure, List<CatalogEntry>>> searchAllergens(String query) =>
      patientProfileRepo.searchAllergens(query);

  Future<void> load() async {
    if (state.status == ProfileSetupStatus.loadFailed) {
      emit(state.copyWith(status: ProfileSetupStatus.loading));
    }
    final result = await patientProfileRepo.getProfile();
    if (isClosed) return;
    result.fold(
      (failure) => emit(
        state.copyWith(status: ProfileSetupStatus.loadFailed, failure: failure),
      ),
      _update,
    );
  }

  void setDateOfBirth(DateTime date) =>
      _update(state.profile.copyWith(dateOfBirth: date));

  void selectGender(Gender gender) {
    if (gender == state.profile.gender) return;
    _update(state.profile.copyWith(gender: gender, isPregnant: () => null));
  }

  void setPregnant(bool value) =>
      _update(state.profile.copyWith(isPregnant: () => value));

  /// Adds a catalogue condition, or a typed one with no [CatalogEntry].
  void addCondition(ProfileCondition condition) {
    if (condition.name.trim().isEmpty ||
        state.profile.conditions.any((known) => known.sameAs(condition))) {
      return;
    }
    _update(
      state.profile.copyWith(
        conditions: [...state.profile.conditions, condition],
      ),
    );
  }

  void removeCondition(ProfileCondition condition) => _update(
    state.profile.copyWith(
      conditions: [
        for (final known in state.profile.conditions)
          if (!known.sameAs(condition)) known,
      ],
    ),
  );

  void addAllergy(ProfileAllergy allergy) {
    if (allergy.name.trim().isEmpty ||
        state.profile.allergies.any((known) => known.sameAs(allergy))) {
      return;
    }
    _update(
      state.profile.copyWith(allergies: [...state.profile.allergies, allergy]),
    );
  }

  void removeAllergy(ProfileAllergy allergy) => _update(
    state.profile.copyWith(
      allergies: [
        for (final known in state.profile.allergies)
          if (!known.sameAs(allergy)) known,
      ],
    ),
  );

  /// Advances to the next step, or saves after the last (or edited) one.
  Future<void> next() async {
    if (!state.canContinue) return;
    if (!state.isEditing && state.step != ProfileStep.values.last) {
      emit(state.copyWith(step: ProfileStep.values[state.step.index + 1]));
      return;
    }
    emit(state.copyWith(status: ProfileSetupStatus.saving));
    final result = await saveProfileUseCase(state.profile);
    if (isClosed) return;
    emit(
      result.fold(
        (failure) => state.copyWith(
          status: ProfileSetupStatus.failure,
          failure: failure,
        ),
        (_) => state.copyWith(status: ProfileSetupStatus.saved),
      ),
    );
  }

  /// Returns false when there is no earlier step to go back to.
  bool previous() {
    if (state.isEditing || state.step == ProfileStep.values.first) return false;
    emit(state.copyWith(step: ProfileStep.values[state.step.index - 1]));
    return true;
  }

  void _update(MedicalProfile profile) => emit(
    state.copyWith(profile: profile, status: ProfileSetupStatus.editing),
  );
}
