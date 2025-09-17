import 'package:entregas/src/base/api_service/api_service.dart';
import 'package:entregas/src/services/firebase/auth_firebase/firebase_auth_interfaces.dart';

final ApiService apiService = DefaultApiService();

class DefaultSignInService extends SignInService {
  @override
  Future<Map<String, dynamic>> signIn({
    required Map<String, dynamic> bodyParameters,
  }) {
    return apiService.getDataFromPostRequest(
      bodyParameters: bodyParameters,
      url: endpoint,
    );
  }
}
