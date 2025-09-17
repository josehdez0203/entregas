import 'package:entregas/src/data/repository/local_storage/save_local_storage_repository.dart';
import 'package:entregas/src/domain/interfaces/repositories/interfaces.dart';
import 'package:entregas/src/domain/use_cases/local_storage/local_storage_use_case_parameters.dart';

abstract class SaveLocalStorageUseCase {
  execute({required SaveLocalStorageParameters params});
}

class DefaultSaveLocalStorageUseCase extends SaveLocalStorageUseCase {
  final SaveLocalStorageRepository _saveLocalStorageRepository;

  DefaultSaveLocalStorageUseCase({
    SaveLocalStorageRepository? saveLocalStorageRepository,
  }) : _saveLocalStorageRepository =
           saveLocalStorageRepository ?? DefaultSaveLocalStorageRepository();

  @override
  execute({required SaveLocalStorageParameters params}) {
    _saveLocalStorageRepository.saveInLocalStorage(
      key: params.key,
      value: params.value,
    );
  }
}
