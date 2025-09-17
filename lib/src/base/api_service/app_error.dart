import 'dart:convert';

import 'package:entregas/src/base/constants/error_messages.dart';
import 'package:entregas/src/services/firebase/auth_firebase/decodables/auth_error_decodable.dart';

class Failure {
  String? message;
  Map<String, dynamic> error = {};

  @override
  String toString() {
    return message ?? "An error has ocurred";
  }

  Failure.fromMessage({String? message}) {
    message = message;
  }

  Failure.fromBody({required String body}) {
    var jsonData = jsonDecode(body);
    error = jsonData;
  }
  static Failure getFirebaseAuthErrorMessage({
    required Map<String, dynamic> error,
  }) {
    AuthErrorDecodable errorDecodable = AuthErrorDecodable.fromJson(error);

    var message = "";
    errorDecodable.error?.errors?.forEach((e) {
      message = e.message ?? "";
    });
    if (message == "EMAIL_NOT_FOUND") {
      return Failure.fromMessage(
        message: FBFailureMessages.emailNotFoundMessage,
      );
    } else if (message == "INVALID_PASSWORD") {
      return Failure.fromMessage(
        message: FBFailureMessages.invalidPasswordMessage,
      );
    } else if (message == "EMAIL_EXISTS") {
      return Failure.fromMessage(
        message: FBFailureMessages.emailNotFoundMessage,
      );
    } else if (message == "TOO_MANY_ATTEMPTS_TRY_LATER") {
      return Failure.fromMessage(
        message: FBFailureMessages.tooManyAttemptsMessage,
      );
    } else if (message == "INVALID_ID_TOKEN") {
      return Failure.fromMessage(
        message: FBFailureMessages.invalidIdTokenMessage,
      );
    } else if (message == "USER_NOT_FOUND") {
      return Failure.fromMessage(
        message: FBFailureMessages.userNotFoundMessage,
      );
    } else {
      return Failure.fromMessage(message: message);
    }
  }
}
