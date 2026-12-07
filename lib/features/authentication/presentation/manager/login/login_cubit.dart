import 'package:roshita/core/manager/submission/submission_cubit.dart';
import 'package:roshita/features/authentication/domain/usecases/google_account_use_case.dart';
import 'package:roshita/features/authentication/domain/usecases/login_use_case.dart';

class LoginCubit extends SubmissionCubit {
  LoginCubit({required this.loginUseCase, required this.googleAccountUseCase});

  final LoginUseCase loginUseCase;
  final GoogleAccountUseCase googleAccountUseCase;

  Future<void> login({
    required String email,
    required String password,
    required bool rememberMe,
  }) => run(
    () =>
        loginUseCase(email: email, password: password, rememberMe: rememberMe),
  );

  Future<void> loginWithGoogle({required bool rememberMe}) =>
      run(() => googleAccountUseCase.logIn(rememberMe: rememberMe));
}
