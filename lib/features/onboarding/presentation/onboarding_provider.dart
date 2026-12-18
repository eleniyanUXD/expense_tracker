import 'package:flutter/material.dart';
import 'package:expense_tracker/features/onboarding/data/onboarding_repository.dart';

class OnboardingProvider extends ChangeNotifier {
  final OnboardingRepository _onboardingRepository;

  OnboardingProvider(this._onboardingRepository);

  bool _hasCompletedOnboarding = false;
  bool _isLoading = true;

  bool get hasCompletedOnboarding => _hasCompletedOnboarding;
  bool get isLoading => _isLoading;

  Future<void> loadOnboardingStatus() async {
    _isLoading = true;
    notifyListeners();

    _hasCompletedOnboarding = _onboardingRepository.hasCompletedOnboarding();

    _isLoading = false;
    notifyListeners();
  }

  Future<void> completeOnboarding() async {
    await _onboardingRepository.completeOnboarding();

    _hasCompletedOnboarding = true;
    notifyListeners();
  }
}
