import 'package:entregas/src/services/firebase/auth_firebase/firebase_auth_interfaces.dart';

class DefaultGetUserAuthService extends GetUserAuthDataService {
  @override
  Future<Map<String, dynamic>> getUseAuthData({
    required Map<String, dynamic> bodyParameters,
  }) {
    return apiService.getDataFromPostRequest(
      bodyParameters: bodyParameters,
      url: endpoint,
    );
  }
}
