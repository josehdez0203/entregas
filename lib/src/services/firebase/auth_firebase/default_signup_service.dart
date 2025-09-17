import 'package:entregas/src/base/api_service/api_service.dart';
import 'package:entregas/src/services/firebase/auth_firebase/firebase_auth_interfaces.dart';

final ApiService apiService = DefaultApiService();

class DefaultSignUpService extends SignUpService {
  @override
  Future<Map<String, dynamic>> signUp({
    required Map<String, dynamic> bodyParameters,
  }) {
    return apiService.getDataFromPostRequest(
      bodyParameters: bodyParameters,
      url: endpoint,
    );
  }
}
