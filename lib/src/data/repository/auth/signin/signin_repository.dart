import 'package:entregas/src/base/api_service/app_error.dart';
import 'package:entregas/src/domain/interfaces/repositories/interfaces.dart';
import 'package:entregas/src/services/firebase/auth_firebase/decodables/signin_decodable.dart';
import 'package:entregas/src/services/firebase/auth_firebase/default_signin_service.dart';
import 'package:entregas/src/services/firebase/auth_firebase/firebase_auth_interfaces.dart';
import 'package:entregas/src/ui/utils/helpers/result_type.dart';

import 'package:entregas/src/data/repository/auth/signin/signin_body_parameters.dart';

class DefaultSignInRepository extends SignInRepository {
  final SignInService _signInService;
  DefaultSignInRepository({SignInService? signInService})
    : _signInService = signInService ?? DefaultSignInService();

  @override
  Future<Result<SignInDecodable, Failure>> signIn({
    required SigninBodyParameters params,
  }) async {
    try {
      final result = await _signInService.signIn(
        bodyParameters: params.toMap(),
      );
      SignInDecodable decodable = SignInDecodable.fromMap(result);
      return Result.success(decodable);
    } on Failure catch (f) {
      return Result.failure(
        Failure.getFirebaseAuthErrorMessage(error: f.error),
      );
    }
  }
}
