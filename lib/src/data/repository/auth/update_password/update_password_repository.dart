import 'package:entregas/src/base/api_service/app_error.dart';
import 'package:entregas/src/domain/interfaces/repositories/interfaces.dart';
import 'package:entregas/src/services/firebase/auth_firebase/decodables/update_password_decodable.dart';
import 'package:entregas/src/services/firebase/auth_firebase/firebase_auth_interfaces.dart';
import 'package:entregas/src/services/firebase/auth_firebase/update_password_user_service.dart';
import 'package:entregas/src/ui/utils/helpers/result_type.dart';

class DefaultUpdatePasswordRepository extends UpdatePasswordRepository {
  final UpdatePasswordUserService _updatePasswordUserService;
  DefaultUpdatePasswordRepository({
    UpdatePasswordUserService? updatePasswordUserService,
  }) : _updatePasswordUserService =
           updatePasswordUserService ?? DefaultUpdatePasswordUserService();
  @override
  Future<Result<UpdatePasswordDecodable, Failure>> updatePassword({
    required String email,
  }) async {
    try {
      final result = await _updatePasswordUserService.updatePassword(
        email: email,
      );
      UpdatePasswordDecodable decodable = UpdatePasswordDecodable.fromMap(
        result,
      );
      return Result.success(decodable);
    } on Failure catch (f) {
      return Result.failure(
        Failure.getFirebaseAuthErrorMessage(error: f.error),
      );
    }
  }
}
