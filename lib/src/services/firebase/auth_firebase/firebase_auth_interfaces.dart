import 'package:entregas/src/base/api_service/api_service.dart';

abstract class BaseFirebaseService {
  ApiService apiService = DefaultApiService();
  static String baseUrl = 'https://identitytoolkit.googleapis.com/v1/';
  static String apiKey = "AIzaSyAkKpEUuwFeb1LNxCnedk1p9URmji_1s1g";
  static String singUpEndpoint = "accounts:signUp?key=";
  static String signInEndpoint = "accounts:signInWithPassword?key=";
  static String updatePasswordEndpoint = 'accounts:sendOobCode?key=';
  static String getUserDataEndpoint = "accounts:lookup?key=";
}

abstract class SignUpService extends BaseFirebaseService {
  String endpoint =
      BaseFirebaseService.baseUrl +
      BaseFirebaseService.singUpEndpoint +
      BaseFirebaseService.apiKey;
  Future<Map<String, dynamic>> signUp({
    required Map<String, dynamic> bodyParameters,
  });
}

abstract class SignInService extends BaseFirebaseService {
  String endpoint =
      BaseFirebaseService.baseUrl +
      BaseFirebaseService.singUpEndpoint +
      BaseFirebaseService.apiKey;
  Future<Map<String, dynamic>> signIn({
    required Map<String, dynamic> bodyParameters,
  });
}

abstract class UpdatePasswordUserService extends BaseFirebaseService {
  String endpoint =
      BaseFirebaseService.baseUrl +
      BaseFirebaseService.updatePasswordEndpoint +
      BaseFirebaseService.apiKey;

  Future<Map<String, dynamic>> updatePassword({required String email});
}

abstract class GetUserAuthDataService extends BaseFirebaseService {
  String endpoint =
      BaseFirebaseService.baseUrl +
      BaseFirebaseService.getUserDataEndpoint +
      BaseFirebaseService.apiKey;
  Future<Map<String, dynamic>> getUseAuthData({
    required Map<String, dynamic> bodyParameters,
  });
}
