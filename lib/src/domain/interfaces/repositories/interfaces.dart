import 'package:entregas/src/base/api_service/app_error.dart';
import 'package:entregas/src/data/decodables/user_auth_data/user_auth_decodable.dart';
import 'package:entregas/src/data/decodables/user_decodable.dart';
import 'package:entregas/src/data/repository/auth/signin/signin_body_parameters.dart';
import 'package:entregas/src/data/repository/auth/signup/signup_parameters_repository.dart';
import 'package:entregas/src/data/repository/auth/user_data/user_auth_parameters.dart';
import 'package:entregas/src/data/repository/user/user_body_parameters.dart';
import 'package:entregas/src/services/firebase/auth_firebase/decodables/signin_decodable.dart';
import 'package:entregas/src/services/firebase/auth_firebase/decodables/signup_decodable.dart';
import 'package:entregas/src/services/firebase/auth_firebase/decodables/update_password_decodable.dart';
import 'package:entregas/src/ui/utils/helpers/result_type.dart';

// AUTH REPOSITORIOS
abstract class SignUpRepository {
  Future<Result<SignUpDecodable, Failure>> signUp({
    required SignUpRepositoryParameters params,
  });
}

abstract class SignInRepository {
  Future<Result<SignInDecodable, Failure>> signIn({
    required SigninBodyParameters params,
  });
}

abstract class UpdatePasswordRepository {
  Future<Result<UpdatePasswordDecodable, Failure>> updatePassword({
    required String email,
  });
}

abstract class UserAuthDataRepository {
  Future<Result<UserAuthDecodable, Failure>> getUserAuthData({
    required GetUserBodyParameters params,
  });
}

// USER DATA REPOSITORIOS
abstract class SaveUserDataRepository {
  Future<Result<UserDecodable, Failure>> saveUserData({
    required UserBodyParameters params,
  });
}

abstract class FetchUserDataRepository {
  Future<Result<UserDecodable, Failure>> fetchUserData({
    required String localId,
  });
}

// LOCAL STORAGE
abstract class SaveLocalStorageRepository {
  Future<void> saveInLocalStorage({required String key, required String value});
}

abstract class FetchLocalStorageRepository {
  Future<String?> fetchInLocalStorage({required String key});
}

abstract class RemoveLocalStorageRepository {
  Future<void> removeInLocalStorage({required String key});
}
