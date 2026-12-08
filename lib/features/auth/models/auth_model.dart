class AuthModel {
  final String uid;
  final String name;
  final String email;
  final String? photoUrl;

  const AuthModel({
    required this.uid,
    required this.name,
    required this.email,
    this.photoUrl,
  });

  factory AuthModel.fromFirebaseUser(dynamic user) {
    return AuthModel(
      uid: user.uid,
      name: user.displayName ?? '',
      email: user.email ?? '',
      photoUrl: user.photoURL,
    );
  }
}
