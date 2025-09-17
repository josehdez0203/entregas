import 'dart:convert';

SignUpEntity signUpFromJson(String str) =>
    SignUpEntity.fromMap(json.decode(str));

String signUpToJson(SignUpEntity data) => json.encode(data.toJson());

class SignUpEntity {
  String? kind;
  String? idToken;
  String? email;
  String? refreshToken;
  String? expiresIn;
  String? localId;

  SignUpEntity({
    this.kind,
    this.idToken,
    this.email,
    this.refreshToken,
    this.expiresIn,
    this.localId,
  });

  factory SignUpEntity.fromMap(Map<String, dynamic> json) => SignUpEntity(
    kind: json["kind"],
    idToken: json["idToken"],
    email: json["email"],
    refreshToken: json["refreshToken"],
    expiresIn: json["expiresIn"],
    localId: json["localId"],
  );

  Map<String, dynamic> toJson() => {
    "kind": kind,
    "idToken": idToken,
    "email": email,
    "refreshToken": refreshToken,
    "expiresIn": expiresIn,
    "localId": localId,
  };
}
