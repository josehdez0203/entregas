import 'dart:convert';

SignUpDecodable signUpFromJson(String str) =>
    SignUpDecodable.fromMap(json.decode(str));

String signUpToJson(SignUpDecodable data) => json.encode(data.toJson());

class SignUpDecodable {
  String? kind;
  String? idToken;
  String? email;
  String? refreshToken;
  String? expiresIn;
  String? localId;

  SignUpDecodable({
    this.kind,
    this.idToken,
    this.email,
    this.refreshToken,
    this.expiresIn,
    this.localId,
  });

  factory SignUpDecodable.fromMap(Map<String, dynamic> json) => SignUpDecodable(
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
