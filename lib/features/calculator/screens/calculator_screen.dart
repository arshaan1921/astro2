import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import 'dob_numerology_screen.dart';
import 'name_numerology_screen.dart';
import 'phone_numerology_screen.dart';
import 'compatibility_screen.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Numerology Tools")),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.premiumGradient),
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            _buildToolCard(
              context,
              "Date of Birth Analysis",
              "Life Path, Birth Number, and more",
              Icons.calendar_month,
              () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DOBNumerologyScreen())),
            ),
            const SizedBox(height: 16),
            _buildToolCard(
              context,
              "Chaldean Name Numerology",
              "Analyze the vibration of your name",
              Icons.badge,
              () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NameNumerologyScreen())),
            ),
            const SizedBox(height: 16),
            _buildToolCard(
              context,
              "Phone Number Numerology",
              "Is your phone number lucky for you?",
              Icons.phone_android,
              () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PhoneNumberNumerologyScreen())),
            ),
            const SizedBox(height: 16),
            _buildToolCard(
              context,
              "Compatibility Calculator",
              "Check love and business compatibility",
              Icons.favorite,
              () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CompatibilityScreen())),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToolCard(BuildContext context, String title, String subtitle, IconData icon, VoidCallback onTap) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: AppColors.goldAccent.withOpacity(0.1), shape: BoxShape.circle),
          child: Icon(icon, color: AppColors.goldAccent),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.goldAccent),
        onTap: onTap,
      ),
    );
  }
}
