import 'dart:convert';

class SigninEntity {
  String? localId;
  String? email;
  String? displayName;
  String? idToken;
  bool? registered;
  String? refreshToken;
  String? expiresIn;

  SigninEntity({
    this.localId,
    this.email,
    this.displayName,
    this.idToken,
    this.registered,
    this.refreshToken,
    this.expiresIn,
  });

  factory SigninEntity.fromJson(String str) =>
      SigninEntity.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory SigninEntity.fromMap(Map<String, dynamic> json) => SigninEntity(
    localId: json['localId'] ?? "",
    email: json["email"] ?? "",
    displayName: json["displayName"] ?? "",
    idToken: json["idToken"] ?? "",
    registered: json['registered'] ?? "",
    refreshToken: json['refreshToken'] ?? "",
    expiresIn: json['expiresIn'] ?? "",
  );
  Map<String, dynamic> toMap() => {
    "localId": localId,
    "email": email,
    "displayName": displayName,
    "idToken": idToken,
    "registered": registered,
    "refreshToken": refreshToken,
    'expiresIn': expiresIn,
  };
}
