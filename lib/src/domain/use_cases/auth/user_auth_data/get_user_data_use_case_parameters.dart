class GetUserDataUseCaseParameters {
  final String idToken;
  GetUserDataUseCaseParameters({required this.idToken});

  Map<String, dynamic> toMap() => {"idToken": idToken};
}
