import 'dart:convert';
import 'dart:io';

import 'package:entregas/src/base/api_service/app_error.dart';
import 'package:http/http.dart' as http;

abstract class _Exception {
  static String socketExceptionMessage = "No internet connection";
  static String httpException = "Couldn't find the path";
  static String formatException = "Bad response Format";
}

abstract class ApiService {
  Future<Map<String, dynamic>> getDataFromPostRequest({
    required Map<String, dynamic> bodyParameters,
    required String url,
    Map<String, String>? headers,
  });
  Future<Map<String, dynamic>> getDataFromPutRequest({
    required Map<String, dynamic> bodyParameters,
    required String url,
    Map<String, String>? headers,
  });
  Future<Map<String, dynamic>> getDataFromGetRequest({
    required String url,
    Map<String, String>? headers,
  });
}

class DefaultApiService extends ApiService {
  @override
  Future<Map<String, dynamic>> getDataFromGetRequest({
    required String url,
    Map<String, String>? headers,
  }) async {
    final url0 = Uri.parse(url);
    final response = await http.get(url0, headers: headers);
    try {
      if (response.statusCode.toString().contains('20')) {
        var jsonData = jsonDecode(response.body);
        return jsonData;
      } else {
        throw Failure.fromBody(body: response.body);
      }
    } on SocketException {
      throw Failure.fromMessage(message: _Exception.socketExceptionMessage);
    } on HttpException {
      throw Failure.fromMessage(message: _Exception.httpException);
    } on FormatException {
      throw Failure.fromMessage(message: _Exception.formatException);
    }
  }

  @override
  Future<Map<String, dynamic>> getDataFromPostRequest({
    required Map<String, dynamic> bodyParameters,
    required String url,
    Map<String, String>? headers,
  }) async {
    final url0 = Uri.parse(url);
    final response = await http.post(
      url0,
      body: jsonEncode(bodyParameters),
      headers: headers,
    );
    try {
      // TODO: revisar el if con el contains
      if (response.statusCode.toString().contains('20')) {
        var jsonData = jsonDecode(response.body);
        return jsonData;
      } else {
        throw Failure.fromBody(body: response.body);
      }
    } on SocketException {
      throw Failure.fromMessage(message: _Exception.socketExceptionMessage);
    } on HttpException {
      throw Failure.fromMessage(message: _Exception.httpException);
    } on FormatException {
      throw Failure.fromMessage(message: _Exception.formatException);
    }
  }

  @override
  Future<Map<String, dynamic>> getDataFromPutRequest({
    required Map<String, dynamic> bodyParameters,
    required String url,
    Map<String, String>? headers,
  }) async {
    final url0 = Uri.parse(url);
    final response = await http.put(
      url0,
      body: jsonEncode(bodyParameters),
      headers: headers,
    );
    try {
      // TODO: revisar el if con el contains
      if (response.statusCode.toString().contains('20')) {
        var jsonData = jsonDecode(response.body);
        return jsonData;
      } else {
        throw Failure.fromBody(body: response.body);
      }
    } on SocketException {
      throw Failure.fromMessage(message: _Exception.socketExceptionMessage);
    } on HttpException {
      throw Failure.fromMessage(message: _Exception.httpException);
    } on FormatException {
      throw Failure.fromMessage(message: _Exception.formatException);
    }
  }
}
