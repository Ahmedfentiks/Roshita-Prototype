import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/core/errors/failures.dart';
import 'package:roshita/core/utils/service_locator.dart';
import 'package:roshita/features/alternative_medications/domain/entities/alternatives.dart';
import 'package:roshita/features/drug_safety/domain/entities/safety_analysis.dart';
import 'package:roshita/features/drug_safety/domain/repos/safety_analysis_repo.dart';
import 'package:roshita/features/medications/domain/entities/medication.dart';
import 'package:roshita/features/medications/domain/repos/medications_repo/medications_repo.dart';
import 'package:roshita/features/patient_profile/domain/entities/medical_profile.dart';
import 'package:roshita/features/patient_profile/domain/usecases/save_profile_use_case.dart';
import 'package:roshita/features/prescriptions/data/models/prescription_model.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription_draft.dart';
import 'package:roshita/features/prescriptions/domain/repos/prescriptions_repo.dart';
import 'package:roshita/features/prescriptions/domain/entities/prescription_failure.dart';
import 'package:roshita/features/prescriptions/domain/usecases/record_prescription_use_case.dart';
import 'package:roshita/features/prescriptions/domain/usecases/open_prescription_use_case.dart';
import 'package:roshita/features/prescriptions/domain/usecases/cancel_prescription_use_case.dart';
import 'package:roshita/features/prescriptions/domain/usecases/dispense_use_case.dart';
import 'package:roshita/features/authentication/domain/repos/auth_repo.dart';

import 'helpers/fake_api.dart';
import 'helpers/sample_backend.dart';
import 'helpers/test_app.dart';

PrescriptionError? _error<T>(Either<Failure, T> result) => result.fold(
  (failure) => failure is PrescriptionFailure ? failure.error : null,
  (_) => null,
);

const _item = PrescriptionItemDraft(
  drugBankId: 'DB01060',
  drugName: 'Amoxicillin',
  dosageAmount: 500,
  doseUnit: 'mg',
  frequency: 'Every 8 hours',
  route: 'Oral',
  durationDays: 7,
  quantity: 21,
  quantityUnit: 'capsule',
);

void main() {
  group('prescription JSON', () {
    test('reads the documented response', () {
      final prescription = PrescriptionModel.fromJson(
        SampleBackend.prescription(),
      );
      expect(prescription.id, '31');
      expect(prescription.patientProfileId, SampleBackend.patientGuid);
      expect(prescription.doctorName, 'Lina Hassan');
      expect(prescription.source, PrescriptionSource.doctorManualEntry);
      expect(prescription.accessCode, 'K7M3QX9TB2HP');
      expect(prescription.isCancelled, isFalse);
      final item = prescription.items.single;
      expect(item.id, '77');
      expect(item.fullName, 'Amoxicillin 500 mg');
      expect(item.isVerifiedDrug, isTrue);
      expect(item.remainingQuantity, 21);
      expect(item.canDispense, isTrue);
    });

    test('sends a pharmacist draft in the API shape', () {
      final json = PrescriptionModel.pharmacistDraftToJson(
        PharmacistPrescriptionDraft(
          patientEmail: ' sara@example.com ',
          patientDateOfBirth: DateTime(1990, 5, 14),
          prescriptionDate: DateTime(2026, 11, 28),
          source: RecordedSource.paper,
          doctorName: 'Dr. Samir Nabil',
          items: const [
            PrescriptionItemDraft(
              drugName: 'Panadol Extra',
              dosageAmount: 1,
              doseUnit: 'tablet',
              frequency: 'Twice daily',
              route: 'Oral',
            ),
          ],
        ),
      );
      expect(json['patientEmail'], 'sara@example.com');
      expect(json['patientDateOfBirth'], '1990-05-14');
      expect(json['source'], 'PharmacistPaper');
      expect(json['externalDoctorName'], 'Dr. Samir Nabil');
      expect(json['externalDoctorLicenseNumber'], isNull);
      final item = (json['items']! as List).single as Map;
      // Not matched to DrugBank: only the written name is sent.
      expect(item['drugBankId'], isNull);
      expect(item['prescribedDrugName'], 'Panadol Extra');
    });
  });

  group('medications from prescriptions', () {
    Medication medication({int daysAgo = 0, String status = 'Active'}) {
      final prescription = PrescriptionModel.fromJson(
        SampleBackend.prescription(daysAgo: daysAgo, status: status),
      );
      return Medication.fromItem(prescription, prescription.items.single);
    }

    test('a course in progress is current', () {
      final current = medication(daysAgo: 3);
      expect(current.isActive, isTrue);
      expect(current.strength, '500 mg');
      expect(current.frequency, 'Every 8 hours');
    });

    test('a finished course or a cancelled prescription is previous', () {
      expect(medication(daysAgo: 30).isActive, isFalse);
      expect(medication(status: 'Cancelled').isActive, isFalse);
    });
  });

  group('prescription rules', () {
    setUp(() async {
      await setUpDependencies();
      SampleBackend.install(fakeApi);
      fakeApi
        ..on(
          'POST',
          '/api/prescriptions/doctor',
          (_) => FakeResponse.created(SampleBackend.prescription()),
        )
        ..on(
          'POST',
          '/api/prescriptions/pharmacist',
          (_) => FakeResponse.created(SampleBackend.prescription(id: 40)),
        )
        ..on('POST', '/api/prescriptions/open', (request) {
          return request.json['accessCode'] == 'K7M3QX9TB2HP'
              ? FakeResponse.ok(SampleBackend.prescription(accessCode: null))
              : FakeResponse.error(
                  404,
                  'No active prescription matches this access code.',
                );
        })
        ..on(
          'POST',
          '/api/prescriptions/:id/dispensings',
          (request) => FakeResponse.created({
            'id': 1,
            'prescriptionId': 31,
            'pharmacistName': 'Omar Khaled',
            'dispensedAt': '2026-11-29T11:00:00Z',
            'items': [
              for (final line in request.json['items'] as List)
                {
                  'prescriptionItemId': (line as Map)['prescriptionItemId'],
                  'prescribedDrugName': 'Amoxicillin',
                  'quantity': line['quantity'],
                },
            ],
          }),
        );
    });



    test('a pharmacist must identify the patient and the doctor', () async {
      await SampleBackend.signIn(SampleBackend.pharmacistEmail);
      final record = getIt<RecordPrescriptionUseCase>();
      PharmacistPrescriptionDraft draft({
        String email = 'sara@example.com',
        DateTime? born,
        String doctor = 'Dr. Samir',
      }) => PharmacistPrescriptionDraft(
        patientEmail: email,
        patientDateOfBirth: born,
        prescriptionDate: DateTime.now(),
        source: RecordedSource.paper,
        doctorName: doctor,
        items: const [_item],
      );

      expect(
        _error(
          await record(draft(email: 'not-an-email', born: DateTime(1990))),
        ),
        PrescriptionError.invalidPatientEmail,
      );
      expect(
        _error(await record(draft())),
        PrescriptionError.missingDateOfBirth,
      );
      expect(
        _error(await record(draft(born: DateTime(1990), doctor: ' '))),
        PrescriptionError.missingDoctorName,
      );
      expect((await record(draft(born: DateTime(1990)))).isRight(), isTrue);
    });

    test('access codes are read however they are typed', () async {
      await SampleBackend.signIn(SampleBackend.pharmacistEmail);
      final open = getIt<OpenPrescriptionUseCase>();
      final opened = await open(' k7m3-qx9t b2hp ');
      expect(opened.isRight(), isTrue);
      expect(_error(await open('   ')), PrescriptionError.emptyAccessCode);
      final unknown = await open('AAAAAAAAAAAA');
      expect(unknown.isLeft(), isTrue);
    });

    test('dispensing can never pass what is left', () async {
      await SampleBackend.signIn(SampleBackend.pharmacistEmail);
      final prescription = PrescriptionModel.fromJson(
        SampleBackend.prescription(remaining: 7),
      );
      final dispense = getIt<DispenseUseCase>();

      expect(
        _error(await dispense(prescription, {'77': 8})),
        PrescriptionError.quantityTooLarge,
      );
      expect(
        _error(await dispense(prescription, {'77': 0})),
        PrescriptionError.nothingToDispense,
      );
      final record = await dispense(prescription, {'77': 7});
      expect(record.isRight(), isTrue);
      final body = fakeApi
          .sent('POST', '/api/prescriptions/31/dispensings')
          .single
          .json;
      expect(body['items'], [
        {
          'prescriptionItemId': 77,
          'quantity': 7.0,
          'alternativeSuggestionId': null,
        },
      ]);
    });

    test('cancelling needs a reason', () async {
      expect(
        _error(await getIt<CancelPrescriptionUseCase>()('31', '  ')),
        PrescriptionError.emptyReason,
      );
    });

    test("the patient's medications come from their prescriptions", () async {
      await SampleBackend.signIn(SampleBackend.patientEmail);
      final medications = (await getIt<MedicationsRepo>().getMedications())
          .getOrElse(() => fail('no medications'));
      expect(medications.single.fullName, 'Amoxicillin 500 mg');
      expect(
        (await getIt<MedicationsRepo>().getMedication('77')).isRight(),
        isTrue,
      );
      expect(
        (await getIt<MedicationsRepo>().getMedication('nope')).isLeft(),
        isTrue,
      );
      expect(
        (await getIt<PrescriptionsRepo>().getPrescriptions())
            .getOrElse(() => const [])
            .single
            .accessCode,
        'K7M3QX9TB2HP',
      );
    });
  });

  group('safety analysis', () {
    setUp(() async {
      await setUpDependencies();
      SampleBackend.install(fakeApi);
      await SampleBackend.signIn(SampleBackend.patientEmail);
    });

    test('keeps unfinished checks unfinished', () async {
      final analysis = (await getIt<SafetyAnalysisRepo>().analyze('31'))
          .getOrElse(() => fail('no analysis'));
      expect(analysis.hasDetectedRisks, isTrue);
      expect(analysis.allChecksCompleted, isFalse);
      final allergy = analysis.checks.first;
      expect(allergy.type, SafetyCheckType.allergy);
      expect(allergy.findings.single.type, SafetyFindingType.exactAllergyMatch);
      expect(allergy.findings.single.patientFactor, 'Penicillin');
      final pregnancy = analysis.checks.last;
      expect(pregnancy.status, SafetyCheckStatus.couldNotComplete);
      expect(pregnancy.missingInformation, [
        'Pregnancy status is not recorded.',
      ]);
    });

    test('an unknown status is never read as safe', () async {
      fakeApi.on(
        'GET',
        '/api/prescriptions/:id/safety-analysis',
        (_) => FakeResponse.ok({
          ...SampleBackend.safety(),
          'checks': [
            {
              'checkType': 'Something',
              'status': 'Whatever',
              'isComplete': true,
            },
          ],
        }),
      );
      final analysis = (await getIt<SafetyAnalysisRepo>().analyze('31'))
          .getOrElse(() => fail('no analysis'));
      expect(analysis.checks.single.status, SafetyCheckStatus.couldNotComplete);
    });
  });

  group('alternatives', () {

    setUp(() async {
      await setUpDependencies();
      SampleBackend.install(fakeApi);
      Map<String, dynamic> suggestion(String status) => {
        'id': 5,
        'prescriptionItemId': 77,
        'originalDrugName': 'Amoxicillin',
        'proposedDrugName': 'Cefuroxime',
        'alternativeType': 'DifferentActiveIngredient',
        'reason': 'Out of stock',
        'status': status,
        'createdByName': 'Omar Khaled',
        'createdAt': '2026-11-29T10:00:00',
      };
      fakeApi
        ..on(
          'POST',
          '/api/prescription-items/:id/alternative-suggestions',
          (_) => FakeResponse.created(suggestion('Pending')),
        )
        ..on(
          'PUT',
          '/api/alternative-suggestions/:id/approve',
          (_) => FakeResponse.ok(suggestion('Approved')),
        )
        ..on(
          'PUT',
          '/api/alternative-suggestions/:id/reject',
          (_) => FakeResponse.ok(suggestion('Rejected')),
        );
    });


  });

  group('doctor and patient links', () {
    setUp(() async {
      await setUpDependencies();
      SampleBackend.install(fakeApi);
      fakeApi.on(
        'POST',
        '/api/doctor-patient-relationships/doctor/request/:id',
        (_) => FakeResponse.created(SampleBackend.link(status: 'Pending')),
      );
      await SampleBackend.signIn(SampleBackend.doctorEmail);
    });


  });

  group('medical profile', () {
    setUp(() async {
      await setUpDependencies();
      SampleBackend.install(fakeApi, hasProfile: false);
      var created = false;
      fakeApi
        ..on('GET', '/api/PatientProfile/GetMyProfile', (_) {
          return created
              ? FakeResponse.ok(SampleBackend.profile())
              : FakeResponse.error(404, 'Patient profile not found.');
        })
        ..on('POST', '/api/PatientProfile/CreateProfile', (_) {
          created = true;
          return FakeResponse.created(SampleBackend.profile(withData: false));
        })
        ..on(
          'PUT',
          '/api/PatientProfile/UpdateProfile',
          (_) => FakeResponse.ok(SampleBackend.profile()),
        )
        ..on(
          'POST',
          '/api/PatientConditions/AddCatalogCondition',
          (_) => const FakeResponse.created({}),
        )
        ..on(
          'POST',
          '/api/PatientConditions/AddCustomCondition',
          (_) => const FakeResponse.created({}),
        )
        ..on(
          'DELETE',
          '/api/PatientConditions/RemoveCondition/:id',
          (_) => const FakeResponse.noContent(),
        )
        ..on(
          'POST',
          '/api/patient-allergies',
          (_) => const FakeResponse.created({}),
        )
        ..on(
          'DELETE',
          '/api/patient-allergies/:id',
          (_) => const FakeResponse.noContent(),
        );
      await SampleBackend.signIn(SampleBackend.patientEmail);
    });

    test('a new profile is created and remembered on the session', () async {
      expect(getIt<AuthRepo>().currentUser?.hasProfile, isFalse);
      final result = await getIt<SaveProfileUseCase>()(
        MedicalProfile(
          dateOfBirth: DateTime(1990, 5, 14),
          gender: Gender.female,
          isPregnant: false,
          conditions: const [
            ProfileCondition(catalogId: '12', name: 'Type 2 Diabetes'),
          ],
          allergies: const [ProfileAllergy(name: 'Latex')],
        ),
      );
      expect(
        result.getOrElse(() => fail('$result')),
        SampleBackend.patientGuid,
      );
      expect(
        getIt<AuthRepo>().currentUser?.patientId,
        SampleBackend.patientGuid,
      );
      final created = fakeApi
          .sent('POST', '/api/PatientProfile/CreateProfile')
          .single
          .json;
      expect(created, {
        'dateOfBirth': '1990-05-14',
        'biologicalSex': 'Female',
        'isPregnant': false,
      });
      expect(
        fakeApi
            .sent('POST', '/api/PatientConditions/AddCatalogCondition')
            .single
            .json,
        {'medicalConditionId': 12},
      );
      expect(
        fakeApi
            .sent('POST', '/api/patient-allergies')
            .single
            .json['allergyName'],
        'Latex',
      );
    });

    test('an update sends only what changed', () async {
      await getIt<SaveProfileUseCase>()(
        MedicalProfile(
          dateOfBirth: DateTime(1990, 5, 14),
          gender: Gender.female,
          isPregnant: false,
        ),
      );
      fakeApi.requests.clear();

      // The saved profile has diabetes and penicillin.
      final result = await getIt<SaveProfileUseCase>()(
        MedicalProfile(
          dateOfBirth: DateTime(1990, 5, 14),
          gender: Gender.female,
          isPregnant: true,
          conditions: const [
            ProfileCondition(id: '5', catalogId: '12', name: 'Type 2 Diabetes'),
          ],
          allergies: const [],
        ),
      );
      expect(result.isRight(), isTrue);
      expect(
        fakeApi.sent('PUT', '/api/PatientProfile/UpdateProfile'),
        hasLength(1),
      );
      expect(
        fakeApi.sent('POST', '/api/PatientConditions/AddCatalogCondition'),
        isEmpty,
      );
      expect(fakeApi.sent('DELETE', '/api/patient-allergies/3'), hasLength(1));
    });

    test('a date of birth is required', () async {
      final result = await getIt<SaveProfileUseCase>()(
        const MedicalProfile(gender: Gender.male),
      );
      expect(result.isLeft(), isTrue);
      expect(
        fakeApi.sent('POST', '/api/PatientProfile/CreateProfile'),
        isEmpty,
      );
    });
  });
}
