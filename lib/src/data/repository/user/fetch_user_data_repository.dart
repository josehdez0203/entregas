import 'package:entregas/src/base/api_service/app_error.dart';
import 'package:entregas/src/data/decodables/user_decodable.dart';
import 'package:entregas/src/domain/interfaces/repositories/interfaces.dart';
import 'package:entregas/src/services/firebase/realtime_services/realtime_interfaces.dart';
import 'package:entregas/src/services/firebase/realtime_services/realtime_services.dart';
import 'package:entregas/src/ui/utils/helpers/result_type.dart';

// extension Paths on DefaultFetchUserDataRepository {}

class DefaultFetchUserDataRepository extends FetchUserDataRepository {
  static String path = "users/";
  final RealtimeDBService _realtimeDBService;
  DefaultFetchUserDataRepository({RealtimeDBService? realtimeDBService})
    : _realtimeDBService = realtimeDBService ?? DefaultRealtimeDBServices();

  @override
  Future<Result<UserDecodable, Failure>> fetchUserData({
    required String localId,
  }) async {
    var fullpath = path + localId;
    try {
      final result = await _realtimeDBService.getData(path: fullpath);
      UserDecodable decodable = UserDecodable.fromMap(result);
      return Result.success(decodable);
    } on Failure catch (f) {
      return Result.failure(f);
    }
  }
}
