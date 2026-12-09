import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:expense_tracker/features/profile/presentation/profile_provider.dart';
import 'package:expense_tracker/features/profile/presentation/widgets/profile_header.dart';
import 'package:expense_tracker/features/profile/presentation/widgets/profile_info_tile.dart';
import 'package:expense_tracker/features/profile/presentation/widgets/profile_action_tile.dart';
import 'package:expense_tracker/features/auth/presentation/auth_provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<ProfileProvider>().loadProfile();
      }
    });
  }

  Future<void> _confirmSignOut() async {
    final shouldSignOut = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Sign Out'),
          content: const Text(
            'Are you sure you want to sign out of your account?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Sign Out'),
            ),
          ],
        );
      },
    );

    if (shouldSignOut != true || !mounted) return;

    final authProvider = context.read<AuthProvider>();
    await authProvider.signOut();

    if (authProvider.errorMessage != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            authProvider.errorMessage ??
                'Unable to sign out. Please try again.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final profileProvider = context.watch<ProfileProvider>();
    final profile = profileProvider.profile;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Profile',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: _buildBody(profileProvider, profile),
    );
  }

  Widget _buildBody(ProfileProvider profileProvider, profile) {
    if (profileProvider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (profileProvider.errorMessage != null || profile == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.person_off_outlined, size: 48),
              const SizedBox(height: 12),
              Text(
                profileProvider.errorMessage ?? 'Unable to load profile.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: profileProvider.loadProfile,
                child: const Text('Try Again'),
              ),
            ],
          ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 12),

        ProfileHeader(profile: profile),

        const SizedBox(height: 32),

        Text(
          'Account Information',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 12),

        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Colors.grey.shade300),
          ),
          child: Column(
            children: [
              ProfileInfoTile(
                icon: Icons.person_outline,
                title: 'Full Name',
                value: profile.name.isNotEmpty ? profile.name : 'Not provided',
              ),
              const Divider(height: 1),
              ProfileInfoTile(
                icon: Icons.email_outlined,
                title: 'Email Address',
                value: profile.email,
              ),
              const Divider(height: 1),
              ProfileInfoTile(
                icon: Icons.verified_user_outlined,
                title: 'Email Verification',
                value: profile.emailVerified ? 'Verified' : 'Not verified',
                trailing: Icon(
                  profile.emailVerified
                      ? Icons.check_circle
                      : Icons.info_outline,
                  color: profile.emailVerified ? Colors.green : Colors.orange,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 28),

        Text(
          'Account Actions',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 12),

        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Colors.grey.shade300),
          ),
          child: ProfileActionTile(
            icon: Icons.logout,
            title: 'Sign Out',
            iconColor: Colors.red,
            textColor: Colors.red,
            onTap: _confirmSignOut,
          ),
        ),
      ],
    );
  }
}
