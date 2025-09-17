import 'package:entregas/src/base/api_service/app_error.dart';
import 'package:entregas/src/data/decodables/user_auth_data/user_auth_decodable.dart';
import 'package:entregas/src/data/repository/auth/user_data/user_auth_parameters.dart';
import 'package:entregas/src/domain/interfaces/repositories/interfaces.dart';
import 'package:entregas/src/services/firebase/auth_firebase/firebase_auth_interfaces.dart';
import 'package:entregas/src/services/firebase/auth_firebase/get_user_data_service.dart';
import 'package:entregas/src/ui/utils/helpers/result_type.dart';

class DefaultUserAuthDataRepository extends UserAuthDataRepository {
  final GetUserAuthDataService _getUserAuthDataService;

  DefaultUserAuthDataRepository({
    GetUserAuthDataService? getUserAuthDataService,
  }) : _getUserAuthDataService =
           getUserAuthDataService ?? DefaultGetUserAuthService();

  @override
  Future<Result<UserAuthDecodable, Failure>> getUserAuthData({
    required GetUserBodyParameters params,
  }) async {
    try {
      final result = await _getUserAuthDataService.getUseAuthData(
        bodyParameters: params.toMap(),
      );
      UserAuthDecodable decodable = UserAuthDecodable.fromMap(result);
      return Result.success(decodable);
    } on Failure catch (f) {
      return Result.failure(
        Failure.getFirebaseAuthErrorMessage(error: f.error),
      );
    }
  }
}
