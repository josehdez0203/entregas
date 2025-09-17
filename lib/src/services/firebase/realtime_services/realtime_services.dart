import 'package:entregas/src/base/api_service/api_service.dart';
import 'package:entregas/src/base/api_service/app_error.dart';
import 'package:entregas/src/services/firebase/realtime_services/realtime_interfaces.dart';

class DefaultRealtimeDBServices extends RealtimeDBService {
  final ApiService _apiService;

  DefaultRealtimeDBServices({ApiService? apiService})
    : _apiService = apiService ?? DefaultApiService();

  @override
  Future<Map<String, dynamic>> getData({required String path}) async {
    var endPoint = baseUrl + path + endUrl;

    try {
      final result = await _apiService.getDataFromGetRequest(url: endPoint);
      return result;
    } on Failure catch (f) {
      return f.error;
    }
  }

  @override
  Future<Map<String, dynamic>> postData({
    required Map<String, dynamic> bodyParameters,
    required String path,
  }) async {
    var endPoint = baseUrl + path + endUrl;
    try {
      final result = await _apiService.getDataFromPostRequest(
        bodyParameters: bodyParameters,
        url: endPoint,
      );
      return result;
    } on Failure catch (f) {
      return f.error;
    }
  }

  @override
  Future<Map<String, dynamic>> putData({
    required Map<String, dynamic> bodyParameters,
    required String path,
  }) async {
    var endPoint = baseUrl + path + endUrl;
    try {
      final result = await _apiService.getDataFromPutRequest(
        bodyParameters: bodyParameters,
        url: endPoint,
      );
      return result;
    } on Failure catch (f) {
      return f.error;
    }
  }
}
