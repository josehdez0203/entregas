import 'package:entregas/src/base/api_service/app_error.dart';
import 'package:entregas/src/data/repository/auth/signup/signup_parameters_repository.dart';
import 'package:entregas/src/domain/interfaces/repositories/interfaces.dart';
import 'package:entregas/src/services/firebase/auth_firebase/decodables/signup_decodable.dart';
import 'package:entregas/src/services/firebase/auth_firebase/default_signup_service.dart';
import 'package:entregas/src/services/firebase/auth_firebase/firebase_auth_interfaces.dart';
import 'package:entregas/src/ui/utils/helpers/result_type.dart';

class DefaultSignUpRepository extends SignUpRepository {
  // TODO: puede fallar por el final
  final SignUpService _signUpService;

  DefaultSignUpRepository({SignUpService? signUpService})
    : _signUpService = signUpService ?? DefaultSignUpService();
  @override
  Future<Result<SignUpDecodable, Failure>> signUp({
    required SignUpRepositoryParameters params,
  }) async {
    try {
      final result = await _signUpService.signUp(
        bodyParameters: params.toMap(),
      );
      SignUpDecodable decodable = SignUpDecodable.fromMap(result);
      return Result.success(decodable);
    } on Failure catch (f) {
      return Result.failure(
        Failure.getFirebaseAuthErrorMessage(error: f.error),
      );
    }
  }
}
