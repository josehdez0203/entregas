import 'package:entregas/src/services/firebase/auth_firebase/firebase_auth_interfaces.dart';
import 'package:entregas/src/services/firebase/auth_firebase/update_password_parameters.dart';

class DefaultUpdatePasswordUserService extends UpdatePasswordUserService {
  final String _requestType = 'PASSWORD_RESET';
  @override
  Future<Map<String, dynamic>> updatePassword({required String email}) {
    final params = UpdatePasswordParameters(
      requestType: _requestType,
      email: email,
    );
    return apiService.getDataFromPostRequest(
      bodyParameters: params.toMap(),
      url: endpoint,
    );
  }
}
