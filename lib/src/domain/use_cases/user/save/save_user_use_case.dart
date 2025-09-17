import 'package:entregas/src/base/api_service/app_error.dart';
import 'package:entregas/src/base/constants/error_messages.dart';
import 'package:entregas/src/data/repository/user/save_user_data_repository.dart';
import 'package:entregas/src/data/repository/user/user_body_parameters.dart';
import 'package:entregas/src/domain/entities/user/user_entity.dart';
import 'package:entregas/src/domain/interfaces/repositories/interfaces.dart';
import 'package:entregas/src/domain/use_cases/user/save/save_user_data_parameters.dart';
import 'package:entregas/src/ui/utils/helpers/result_type.dart';

abstract class SaveUserDataUseCase {
  Future<Result<UserEntity, Failure>> execute({
    required SaveUserDataUseCaseParameters params,
  });
}

class DefaultSaveUserDataUseCase extends SaveUserDataUseCase {
  final SaveUserDataRepository _saveUserDataRepository;

  DefaultSaveUserDataUseCase({SaveUserDataRepository? saveUserDataRepository})
    : _saveUserDataRepository =
          saveUserDataRepository ?? DefaultSaveUserDataRepository();

  @override
  Future<Result<UserEntity, Failure>> execute({
    required SaveUserDataUseCaseParameters params,
  }) {
    UserBodyParameters parameters = UserBodyParameters(
      localId: params.localId,
      role: params.role?.toShortString(),
      username: params.username,
      email: params.email,
      phone: params.phone,
      dateOfBirth: params.dateOfBirth,
      startDate: params.startDate,
      photo: params.photo,
      shippingAddress: params.shippingAddress,
      billingAddress: params.billingAddress,
      idToken: params.idToken,
    );
    return _saveUserDataRepository.saveUserData(params: parameters).then((
      result,
    ) {
      switch (result.status) {
        case ResultStatus.success:
          if (result.value == null) {
            return Result.failure(
              Failure.fromMessage(
                message: AppFailureMessage.unExpectedErrorMessage,
              ),
            );
          }
          var entity = UserEntity.fromMap(result.value!.toMap());
          return Result.success(entity);
        case ResultStatus.error:
          return Result.failure(result.error);
      }
    });
  }
}
