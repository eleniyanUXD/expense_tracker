import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:expense_tracker/features/auth/presentation/auth_provider.dart';
import 'package:expense_tracker/features/auth/presentation/signin_screen.dart';
import 'package:expense_tracker/features/onboarding/presentation/onboarding_provider.dart';
import 'package:expense_tracker/features/onboarding/presentation/onboarding_screen.dart';
import 'package:expense_tracker/navigation/main_navigation.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = context.read<AuthProvider>();
    final onboardingProvider = context.watch<OnboardingProvider>();

    return StreamBuilder(
      stream: authProvider.authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasError) {
          return const Scaffold(
            body: Center(
              child: Text('Something went wrong. Please restart the app.'),
            ),
          );
        }

        // Existing authenticated users go straight to the app.
        if (snapshot.data != null) {
          return const MainNavigation();
        }

        // Wait until the saved onboarding status is loaded.
        if (onboardingProvider.isLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // Show onboarding to first-time users.
        if (!onboardingProvider.hasCompletedOnboarding) {
          return const OnboardingScreen();
        }

        // Show sign-in after onboarding has been completed.
        return const SigninScreen();
      },
    );
  }
}
