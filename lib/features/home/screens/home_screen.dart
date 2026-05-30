import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/colors.dart';
import '../../calculator/screens/dob_numerology_screen.dart';
import '../../calculator/screens/name_numerology_screen.dart';
import '../../calculator/screens/phone_numerology_screen.dart';
import '../../calculator/screens/compatibility_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.premiumGradient),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              _buildAppBar(context),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDailyLuckyNumber(context),
                      const SizedBox(height: 24),
                      _buildSectionTitle(context, "Numerology Calculators"),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: _buildCalculatorsGrid(context),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 8),
                      _buildSectionTitle(context, "Premium Services"),
                      const SizedBox(height: 16),
                      _buildPremiumBanner(context),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SliverAppBar(
      floating: true,
      backgroundColor: Colors.transparent,
      title: Row(
        children: [
          CircleAvatar(
            backgroundColor: AppColors.goldAccent.withOpacity(0.2),
            child: const Icon(Icons.person, color: AppColors.goldAccent),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Welcome back,", style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
              Text("Cosmic Soul", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textGold)),
            ],
          ),
        ],
      ),
      actions: [
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.notifications_none, color: AppColors.goldAccent),
        ),
      ],
    );
  }

  Widget _buildDailyLuckyNumber(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.goldAccent.withOpacity(0.1), AppColors.surfaceColor],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.goldAccent.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          const Text("Your Daily Lucky Number", style: TextStyle(color: AppColors.textSecondary)),
          const SizedBox(height: 10),
          Text(
            "7",
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  fontSize: 64,
                  color: AppColors.textGold,
                  shadows: [Shadow(color: AppColors.goldAccent, blurRadius: 20)],
                ),
          ).animate().shimmer(duration: 2.seconds),
          const SizedBox(height: 10),
          const Text("Positive Affirmation:", style: TextStyle(color: AppColors.goldAccent, fontWeight: FontWeight.bold)),
          const Text(
            "\"I am aligned with the abundance of the universe.\"",
            textAlign: TextAlign.center,
            style: TextStyle(fontStyle: FontStyle.italic, color: AppColors.textPrimary),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textGold),
    );
  }

  Widget _buildCalculatorsGrid(BuildContext context) {
    return SliverGrid(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 1.1,
      ),
      delegate: SliverChildListDelegate([
        _buildFeatureCard(
          context,
          "DOB Numerology",
          Icons.calendar_month,
          () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DOBNumerologyScreen())),
        ),
        _buildFeatureCard(
          context,
          "Name Numerology",
          Icons.badge,
          () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NameNumerologyScreen())),
        ),
        _buildFeatureCard(
          context,
          "Phone Numerology",
          Icons.phone_android,
          () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PhoneNumberNumerologyScreen())),
        ),
        _buildFeatureCard(
          context,
          "Compatibility",
          Icons.favorite,
          () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CompatibilityScreen())),
        ),
      ]),
    );
  }

  Widget _buildFeatureCard(BuildContext context, String title, IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surfaceColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withOpacity(0.05)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: AppColors.goldAccent),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPremiumBanner(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 120),
      decoration: BoxDecoration(
        image: const DecorationImage(
          image: NetworkImage("https://images.unsplash.com/photo-1534447677768-be436bb09401?w=800&q=80"),
          fit: BoxFit.cover,
          opacity: 0.4,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.goldAccent.withOpacity(0.5)),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [Colors.black.withOpacity(0.8), Colors.transparent],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Unlock Premium Destiny Report", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.textGold)),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.goldAccent,
                minimumSize: const Size(120, 36),
              ),
              child: const Text("Go Premium", style: TextStyle(fontSize: 12)),
            ),
          ],
        ),
      ),
    );
  }
}
