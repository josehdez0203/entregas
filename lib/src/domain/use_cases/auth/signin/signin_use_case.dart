import 'package:entregas/src/base/api_service/app_error.dart';
import 'package:entregas/src/base/constants/error_messages.dart';
import 'package:entregas/src/data/repository/auth/signin/signin_body_parameters.dart';
import 'package:entregas/src/data/repository/auth/signin/signin_repository.dart';
import 'package:entregas/src/domain/entities/auth/signin_entity.dart';
import 'package:entregas/src/domain/interfaces/repositories/interfaces.dart';
import 'package:entregas/src/ui/utils/helpers/result_type.dart';

abstract class SigninUseCase {
  Future<Result<SigninEntity, Failure>> execute({
    required SigninBodyParameters params,
  });
}

class DefaultSignInUseCase extends SigninUseCase {
  final SignInRepository _signInRepository;

  DefaultSignInUseCase({SignInRepository? signinRepository})
    : _signInRepository = signinRepository ?? DefaultSignInRepository();

  @override
  Future<Result<SigninEntity, Failure>> execute({
    required SigninBodyParameters params,
  }) {
    return _signInRepository
        .signIn(
          params: SigninBodyParameters(
            email: params.email,
            password: params.password,
          ),
        )
        .then((result) {
          switch (result.status) {
            case ResultStatus.success:
              if (result.value == null) {
                return Result.failure(
                  Failure.fromMessage(
                    message: AppFailureMessage.unExpectedErrorMessage,
                  ),
                );
              }
              var entity = SigninEntity.fromMap(result.value!.toJson());
              return Result.success(entity);
            case ResultStatus.error:
              return Result.failure(result.error);
          }
        });
  }
}
