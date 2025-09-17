import 'dart:convert';

AuthErrorDecodable errorDecodableFromJson(String str) =>
    AuthErrorDecodable.fromJson(json.decode(str));

String errorDecodableToJson(AuthErrorDecodable data) =>
    json.encode(data.toJson());

class AuthErrorDecodable {
  ErrorDecodableError? error;

  AuthErrorDecodable({this.error});

  factory AuthErrorDecodable.fromJson(Map<String, dynamic> json) =>
      AuthErrorDecodable(
        error: json["error"] == null
            ? null
            : ErrorDecodableError.fromJson(json["error"]),
      );

  Map<String, dynamic> toJson() => {"error": error?.toJson()};
}

class ErrorDecodableError {
  int? code;
  String? message;
  List<ErrorElement>? errors;

  ErrorDecodableError({this.code, this.message, this.errors});

  factory ErrorDecodableError.fromJson(Map<String, dynamic> json) =>
      ErrorDecodableError(
        code: json["code"],
        message: json["message"],
        errors: json["errors"] == null
            ? []
            : List<ErrorElement>.from(
                json["errors"]!.map((x) => ErrorElement.fromJson(x)),
              ),
      );

  Map<String, dynamic> toJson() => {
    "code": code,
    "message": message,
    "errors": errors == null
        ? []
        : List<dynamic>.from(errors!.map((x) => x.toJson())),
  };
}

class ErrorElement {
  String? message;
  String? domain;
  String? reason;

  ErrorElement({this.message, this.domain, this.reason});

  factory ErrorElement.fromJson(Map<String, dynamic> json) => ErrorElement(
    message: json["message"],
    domain: json["domain"],
    reason: json["reason"],
  );

  Map<String, dynamic> toJson() => {
    "message": message,
    "domain": domain,
    "reason": reason,
  };
}
