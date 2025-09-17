import 'package:entregas/src/base/api_service/app_error.dart';
import 'package:entregas/src/base/constants/error_messages.dart';
import 'package:entregas/src/data/repository/user/fetch_user_data_repository.dart';
import 'package:entregas/src/domain/entities/user/user_entity.dart';
import 'package:entregas/src/domain/interfaces/repositories/interfaces.dart';
import 'package:entregas/src/ui/utils/helpers/result_type.dart';

abstract class FetchUserDataUseCase {
  execute({required String localId});
}

class DefaultFetchUserDataUseCase extends FetchUserDataUseCase {
  final FetchUserDataRepository _fetchUserDataRepository;

  DefaultFetchUserDataUseCase({
    FetchUserDataRepository? fetchUserDataRepository,
  }) : _fetchUserDataRepository =
           fetchUserDataRepository ?? DefaultFetchUserDataRepository();

  @override
  execute({required String localId}) {
    return _fetchUserDataRepository.fetchUserData(localId: localId).then((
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
          return Result.success(UserEntity.fromMap(result.value!.toMap()));
        case ResultStatus.error:
          return Result.failure(result.error);
      }
    });
  }
}
