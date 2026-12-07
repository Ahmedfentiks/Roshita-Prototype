@Tags(['live'])
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:roshita/core/utils/network/api_client.dart';
import 'package:roshita/core/utils/network/api_exception.dart';
import 'package:roshita/core/utils/network/token_store.dart';
import 'package:roshita/features/authentication/data/datasource/remote/api_auth_remote.dart';
import 'package:roshita/features/authentication/data/datasource/remote/auth_remote.dart';
import 'package:roshita/features/authentication/domain/entities/auth_failure.dart';
import 'package:roshita/features/medications/data/datasource/remote/drugs_remote.dart';
import 'package:roshita/features/patient_profile/data/datasource/remote/patient_profile_remote.dart';

/// Read-only checks against the production API. They create nothing and only
/// call public endpoints, plus one log in with an address that cannot exist.
/// Run with: `ROSHITA_LIVE=1 flutter test --tags live`
void main() {
  final enabled = Platform.environment['ROSHITA_LIVE'] == '1';
  final client = ApiClient(tokenStore: InMemoryTokenStore());

  test('the condition catalogue answers in the shape the app reads', () async {
    final results = await PatientProfileRemote(apiClient: client)
        .searchConditions('diab');
    expect(results, isNotEmpty);
    expect(results.first.id, isNotEmpty);
    expect(results.first.name, isNotEmpty);
  }, skip: !enabled);

  test('the allergen catalogue answers in the shape the app reads', () async {
    final results = await PatientProfileRemote(apiClient: client)
        .searchAllergens('pen');
    expect(results, isNotEmpty);
    expect(results.first.name, isNotEmpty);
  }, skip: !enabled);

  test('an unknown account is refused as a wrong password', () async {
    await expectLater(
      ApiAuthRemote(apiClient: client)
          .login(email: 'nobody@roshita.invalid', password: 'Wrong123!'),
      throwsA(
        isA<AuthException>().having(
          (error) => error.error,
          'error',
          AuthError.incorrectPassword,
        ),
      ),
    );
  }, skip: !enabled);

  test('drug search needs a signed in user', () async {
    await expectLater(
      DrugsRemote(apiClient: client).search('amox'),
      throwsA(
        isA<ApiException>().having(
          (error) => error.kind,
          'kind',
          ApiErrorKind.unauthorized,
        ),
      ),
    );
  }, skip: !enabled);
}
