import 'package:entregas/src/data/repository/local_storage/fetch_local_storage_repository.dart';
import 'package:entregas/src/domain/interfaces/repositories/interfaces.dart';
import 'package:entregas/src/domain/use_cases/local_storage/local_storage_use_case_parameters.dart';

abstract class FetchLocalStorageUseCase {
  Future<String?> execute({required FetchLocalStorageParameters params});
}

class DefaultFetchLocalStorageUseCase extends FetchLocalStorageUseCase {
  final FetchLocalStorageRepository _fetchLocalStorageRepository;

  DefaultFetchLocalStorageUseCase({
    FetchLocalStorageRepository? fetchLocalStorageRepository,
  }) : _fetchLocalStorageRepository =
           fetchLocalStorageRepository ?? DefaultFetchLocalStorageRepository();

  @override
  Future<String?> execute({required FetchLocalStorageParameters params}) async {
    return await _fetchLocalStorageRepository.fetchInLocalStorage(
      key: params.key,
    );
  }
}
