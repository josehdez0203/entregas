import 'package:entregas/src/data/repository/local_storage/remove_local_storage_repository.dart';
import 'package:entregas/src/domain/interfaces/repositories/interfaces.dart';
import 'package:entregas/src/domain/use_cases/local_storage/local_storage_use_case_parameters.dart';

abstract class RemoveLocalStorageUseCase {
  Future<void> execute({required RemoveLocalStorageParameters params});
}

class DefaultRemoveLocalStorageUseCase extends RemoveLocalStorageUseCase {
  final RemoveLocalStorageRepository _removeLocalStorageRepository;

  DefaultRemoveLocalStorageUseCase({
    RemoveLocalStorageRepository? removeLocalStorageRepository,
  }) : _removeLocalStorageRepository =
           removeLocalStorageRepository ??
           DefaultRemoveLocalStorageRepository();
  @override
  Future<void> execute({required RemoveLocalStorageParameters params}) async {
    return await _removeLocalStorageRepository.removeInLocalStorage(
      key: params.key,
    );
  }
}
