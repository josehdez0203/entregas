import 'dart:convert';

class UpdatePasswordParameters {
  String requestType;
  String email;
  UpdatePasswordParameters({required this.requestType, required this.email});

  factory UpdatePasswordParameters.fromJson(String str) =>
      UpdatePasswordParameters.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UpdatePasswordParameters.fromMap(Map<String, dynamic> json) =>
      UpdatePasswordParameters(
        requestType: json['requestType'],
        email: json['email'],
      );

  Map<String, dynamic> toMap() => {"requestType": requestType, "email": email};
}
