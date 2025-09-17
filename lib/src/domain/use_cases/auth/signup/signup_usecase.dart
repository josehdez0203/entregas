import 'package:entregas/src/base/api_service/app_error.dart';
import 'package:entregas/src/base/constants/error_messages.dart';
import 'package:entregas/src/data/repository/auth/signup/signup_repository.dart';
import 'package:entregas/src/data/repository/auth/signup/signup_parameters_repository.dart';
import 'package:entregas/src/domain/entities/auth/signup_entity.dart';
import 'package:entregas/src/domain/entities/user/user_entity.dart';
import 'package:entregas/src/domain/interfaces/repositories/interfaces.dart';
import 'package:entregas/src/domain/use_cases/auth/signup/signup_parameters.dart';
import 'package:entregas/src/domain/use_cases/user/save/save_user_data_parameters.dart';
import 'package:entregas/src/domain/use_cases/user/save/save_user_use_case.dart';
import 'package:entregas/src/ui/utils/helpers/date_helper.dart';
import 'package:entregas/src/ui/utils/helpers/result_type.dart';
import 'package:entregas/src/ui/utils/helpers/user_photo_helper.dart';

abstract class SignUpUseCase {
  Future<Result<SignUpEntity, Failure>> execute({
    required SignupUseCaseParameters params,
  });
}

class DefaultSignUpUsecase extends SignUpUseCase {
  final SignUpRepository _signUpRepository;
  final SaveUserDataUseCase _saveUserDataUseCase;

  DefaultSignUpUsecase({
    SignUpRepository? signUpRepository,
    SaveUserDataUseCase? saveUserDataUseCase,
  }) : _signUpRepository = signUpRepository ?? DefaultSignUpRepository(),
       _saveUserDataUseCase =
           saveUserDataUseCase ?? DefaultSaveUserDataUseCase();

  @override
  Future<Result<SignUpEntity, Failure>> execute({
    required SignupUseCaseParameters params,
  }) {
    return _signUpRepository
        .signUp(
          params: SignUpRepositoryParameters(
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
              SignUpEntity entity = SignUpEntity.fromMap(
                result.value!.toJson(),
              );
              //guardamos datos del usuario
              saveUserDataInDataBase(params: params, entity: entity);
              return Result.success(entity);
            case ResultStatus.error:
              return Result.failure(result.error);
          }
        });
  }
}

extension on DefaultSignUpUsecase {
  Future<Result<SignUpEntity, Failure>> saveUserDataInDataBase({
    required SignupUseCaseParameters params,
    required SignUpEntity entity,
  }) {
    SaveUserDataUseCaseParameters _params = SaveUserDataUseCaseParameters(
      localId: entity.localId,
      role: UserRole.user,
      username: params.username,
      phone: params.phone,
      dateOfBirth: params.date,
      startDate: DateHelper.getStartDate(),
      photo: UserPhotoHelper.defaultUserPhoto,
      shippingAddress: '',
      billingAddress: "",
      idToken: entity.idToken,
    );
    return _saveUserDataUseCase.execute(params: _params).then((result) {
      switch (result.status) {
        case ResultStatus.success:
          return Result.success(entity);
        case ResultStatus.error:
          return Result.failure(result.error);
      }
    });
  }
}
