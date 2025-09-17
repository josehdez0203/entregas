import 'package:entregas/src/base/api_service/app_error.dart';
import 'package:entregas/src/base/constants/error_messages.dart';
import 'package:entregas/src/data/decodables/user_decodable.dart';
import 'package:entregas/src/data/repository/user/user_body_parameters.dart';
import 'package:entregas/src/domain/interfaces/repositories/interfaces.dart';
import 'package:entregas/src/services/firebase/realtime_services/realtime_interfaces.dart';
import 'package:entregas/src/services/firebase/realtime_services/realtime_services.dart';
import 'package:entregas/src/ui/utils/helpers/result_type.dart';

abstract class _Paths {
  static String userCollection = "users/";
}

class DefaultSaveUserDataRepository extends SaveUserDataRepository {
  final RealtimeDBService _realtimeDBService;

  DefaultSaveUserDataRepository({RealtimeDBService? realtimeDBService})
    : _realtimeDBService = realtimeDBService ?? DefaultRealtimeDBServices();

  @override
  Future<Result<UserDecodable, Failure>> saveUserData({
    required UserBodyParameters params,
  }) async {
    if (params.localId == null) {
      return Result.failure(
        Failure.fromMessage(message: AppFailureMessage.unExpectedErrorMessage),
      );
    }
    // Creamos el path
    var path = _Paths.userCollection + params.localId!;

    try {
      final result = await _realtimeDBService.putData(
        bodyParameters: params.toMap(),
        path: path,
      );
      UserDecodable userDecodable = UserDecodable.fromMap(result);
      return Result.success(userDecodable);
    } on Failure catch (e) {
      return Result.failure(e);
    }
  }
}
