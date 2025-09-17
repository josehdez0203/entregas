import 'package:entregas/src/base/api_service/app_error.dart';
import 'package:entregas/src/base/constants/error_messages.dart';
import 'package:entregas/src/data/repository/auth/user_data/user_auth_parameters.dart';
import 'package:entregas/src/data/repository/auth/user_data/user_auth_repository.dart';
import 'package:entregas/src/domain/entities/auth/user_auth_data_entity.dart';
import 'package:entregas/src/domain/interfaces/repositories/interfaces.dart';
import 'package:entregas/src/domain/use_cases/auth/user_auth_data/get_user_data_use_case_parameters.dart';
import 'package:entregas/src/ui/utils/helpers/result_type.dart';

abstract class UserAuthDataUseCase {
  Future<Result<UserAuthDataEntity, Failure>> execute({
    required GetUserDataUseCaseParameters params,
  });
}

class DefauilUserAuthDataUseCase extends UserAuthDataUseCase {
  final UserAuthDataRepository _userAuthRepository;

  DefauilUserAuthDataUseCase({UserAuthDataRepository? userAuthRepository})
    : _userAuthRepository =
          userAuthRepository ?? DefaultUserAuthDataRepository();
  @override
  Future<Result<UserAuthDataEntity, Failure>> execute({
    required GetUserDataUseCaseParameters params,
  }) {
    return _userAuthRepository
        .getUserAuthData(params: GetUserBodyParameters(idToken: params.idToken))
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
              return Result.success(
                UserAuthDataEntity.fromMap(result.value!.toMap()),
              );
            case ResultStatus.error:
              return Result.failure(result.error);
          }
        });
  }
}
