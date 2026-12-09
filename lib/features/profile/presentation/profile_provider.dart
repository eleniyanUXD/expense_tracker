import 'package:flutter/material.dart';
import 'package:expense_tracker/features/profile/data/profile_repository.dart';
import 'package:expense_tracker/features/profile/models/profile_model.dart';

class ProfileProvider extends ChangeNotifier {
  final ProfileRepository _profileRepository;

  ProfileProvider(this._profileRepository);

  ProfileModel? _profile;
  bool _isLoading = false;
  String? _errorMessage;

  ProfileModel? get profile => _profile;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadProfile() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _profile = await _profileRepository.getProfile();

      if (_profile == null) {
        _errorMessage = 'No signed-in user found.';
      }
    } catch (e) {
      _errorMessage = 'Unable to load profile. Please try again.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearProfile() {
    _profile = null;
    _errorMessage = null;
    notifyListeners();
  }
}
