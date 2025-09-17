import 'dart:convert';

import 'package:entregas/src/domain/entities/user/user_entity.dart';

class SaveUserDataUseCaseParameters {
  String? localId;
  UserRole? role;
  String? username;
  String? email;
  String? phone;
  String? dateOfBirth;
  String? startDate;
  String? photo;
  String? shippingAddress;
  String? billingAddress;
  String? idToken;
  SaveUserDataUseCaseParameters({
    this.localId,
    this.role,
    this.username,
    this.email,
    this.phone,
    this.dateOfBirth,
    this.startDate,
    this.photo,
    this.shippingAddress,
    this.billingAddress,
    this.idToken,
  });
  factory SaveUserDataUseCaseParameters.fromJson(String str) =>
      SaveUserDataUseCaseParameters.fromMap(jsonDecode(str));

  String toJson() => json.encode(toMap());

  Map<String, dynamic> toMap() => {
    "localId": localId ?? "",
    "role": role ?? "",
    "username": username ?? "",
    "email": email ?? "",
    "phone": phone ?? "",
    "dateOfBirth": dateOfBirth ?? "",
    "startDate": startDate ?? "",
    "photo": photo ?? "",
    "shippingAddress": shippingAddress ?? "",
    "billingAddress": billingAddress ?? "",
    "idToken": idToken ?? "",
  };
  factory SaveUserDataUseCaseParameters.fromMap(Map<String, dynamic> json) =>
      SaveUserDataUseCaseParameters(
        localId: json['localId'],
        role: json['role'],
        username: json['username'],
        phone: json['phone'],
        dateOfBirth: json['dateOfBirth'],
        startDate: json['startDate'],
        photo: json['photo'],
        shippingAddress: json['shippingAddress'],
        billingAddress: json['billingAddress'],
        idToken: json['idToken'],
      );
}
