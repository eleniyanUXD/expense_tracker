import 'package:firebase_auth/firebase_auth.dart';
import 'package:expense_tracker/features/profile/models/profile_model.dart';

class ProfileRepository {
  final FirebaseAuth _firebaseAuth;

  ProfileRepository({FirebaseAuth? firebaseAuth})
    : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance;

  Future<ProfileModel?> getProfile() async {
    final user = _firebaseAuth.currentUser;

    if (user == null) {
      return null;
    }

    return ProfileModel(
      uid: user.uid,
      name: user.displayName ?? '',
      email: user.email ?? '',
      photoUrl: user.photoURL,
      emailVerified: user.emailVerified,
    );
  }
}
