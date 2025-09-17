import 'dart:convert';

class UserAuthDataEntity {
  String? kind;
  List<User>? users;

  UserAuthDataEntity({this.kind, this.users});

  String toJson() => json.encode(toMap());

  factory UserAuthDataEntity.fromMap(Map<String, dynamic> json) =>
      UserAuthDataEntity(kind: json['kind'] ?? "", users: json["users"] ?? "");

  Map<String, dynamic> toMap() => {
    "kind": kind,
    "users": List<dynamic>.from(users!.map((x) => x.toMap())),
  };
}

class User {
  String? localId;
  String? email;
  String? passwordHash;
  bool? emailVerified;
  int? passwordUpdatedAt;
  List<ProviderUserInfo>? providerUserInfo;
  String? validSince;
  String? lastLoginAt;
  String? createdAt;
  DateTime? lastRefreshAt;
  User({
    this.localId,
    this.email,
    this.passwordHash,
    this.emailVerified,
    this.passwordUpdatedAt,
    this.providerUserInfo,
    this.validSince,
    this.lastLoginAt,
    this.createdAt,
    this.lastRefreshAt,
  });

  factory User.fromJson(String str) => User.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory User.fromMap(Map<String, dynamic> json) => User(
    localId: json['localId'] ?? "",
    email: json['email'] ?? "",
    passwordHash: json['passwordHash'] ?? "",
    emailVerified: json['emailVerified'] ?? "",
    passwordUpdatedAt: json['passwordUpdatedAt'] ?? "",
    validSince: json['validSince'] ?? '',
    lastLoginAt: json["lastLoginAt"] ?? "",
    createdAt: json['createdAt'] ?? "",
    lastRefreshAt: json['lastRefreshAt'] ?? "",
  );
  Map<String, dynamic> toMap() => {
    "localId": localId,
    "email": email,
    "passwordHash": passwordHash,
    "emailVerified": emailVerified,
    "passwordUpdatedAt": passwordUpdatedAt,
    "validSince": validSince,
    "lastLoginAt": lastLoginAt,
    "createdAt": createdAt,
    "lastRefreshAt": lastRefreshAt,
  };
}

class ProviderUserInfo {
  String? providerId;
  String? federatedId;
  String? email;
  String? rawId;

  ProviderUserInfo({this.providerId, this.federatedId, this.email, this.rawId});

  factory ProviderUserInfo.fromJson(String str) =>
      ProviderUserInfo.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory ProviderUserInfo.fromMap(Map<String, dynamic> json) =>
      ProviderUserInfo(
        providerId: json['providerId'] ?? "",
        federatedId: json['federatedId'] ?? "",
        email: json['email'] ?? "",
        rawId: json['rawId'] ?? "",
      );
  Map<String, dynamic> toMap() => {
    'providerId': providerId,
    'federatedId': federatedId,
    'email': email,
    "rawId": rawId,
  };
}
