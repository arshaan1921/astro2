import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/colors.dart';
import '../../auth/providers/auth_provider.dart';
import '../../auth/screens/login_screen.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userEmailAsync = ref.watch(userEmailProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("My Profile")),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.premiumGradient),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Center(
                child: CircleAvatar(
                  radius: 50,
                  backgroundColor: AppColors.goldAccent,
                  child: Icon(Icons.person, size: 50, color: Colors.black),
                ),
              ),
              const SizedBox(height: 20),
              userEmailAsync.when(
                data: (email) => Text(
                  email ?? "Guest User",
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                loading: () => const CircularProgressIndicator(),
                error: (_, __) => const Text("Guest User"),
              ),
              const SizedBox(height: 30),
              _buildProfileOption(Icons.star, "Premium Membership", "Active"),
              _buildProfileOption(Icons.history, "My Reports", ""),
              _buildProfileOption(Icons.settings, "Settings", ""),
              _buildProfileOption(Icons.help_outline, "Help & Support", ""),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () async {
                    await ref.read(authServiceProvider).signOut();
                    if (context.mounted) {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (_) => const LoginScreen()),
                        (route) => false,
                      );
                    }
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.red),
                    foregroundColor: Colors.red,
                  ),
                  child: const Text("Logout"),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileOption(IconData icon, String title, String trailing) {
    return ListTile(
      leading: Icon(icon, color: AppColors.goldAccent),
      title: Text(title),
      trailing: Text(trailing, style: const TextStyle(color: AppColors.goldAccent)),
      onTap: () {},
    );
  }
}
