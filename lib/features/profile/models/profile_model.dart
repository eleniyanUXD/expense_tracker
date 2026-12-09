class ProfileModel {
  final String uid;
  final String name;
  final String email;
  final String? photoUrl;
  final bool emailVerified;

  const ProfileModel({
    required this.uid,
    required this.name,
    required this.email,
    this.photoUrl,
    required this.emailVerified,
  });

  factory ProfileModel.fromMap(Map<String, dynamic> map) {
    return ProfileModel(
      uid: map['uid'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      photoUrl: map['photoUrl'],
      emailVerified: map['emailVerified'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'photoUrl': photoUrl,
      'emailVerified': emailVerified,
    };
  }
}
