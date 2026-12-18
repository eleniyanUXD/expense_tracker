import 'package:expense_tracker/database/app_database.dart';

class OnboardingRepository {
  static const String _onboardingKey = 'onboarding_status';

  bool hasCompletedOnboarding() {
    final data = AppDatabase.settings.get(_onboardingKey);

    return data?['completed'] as bool? ?? false;
  }

  Future<void> completeOnboarding() async {
    await AppDatabase.settings.put(_onboardingKey, {'completed': true});
  }
}
