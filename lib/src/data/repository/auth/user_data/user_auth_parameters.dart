class GetUserBodyParameters {
  final String idToken;
  GetUserBodyParameters({required this.idToken});
  Map<String, dynamic> toMap() => {'idToken': idToken};
}
