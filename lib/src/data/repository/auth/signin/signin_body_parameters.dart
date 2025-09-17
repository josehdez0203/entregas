class SigninBodyParameters {
  final String email;
  final String password;

  SigninBodyParameters({required this.email, required this.password});

  Map<String, dynamic> toMap() => {"email": email, "password": password};
}
