import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/colors.dart';

class ConsultScreen extends StatelessWidget {
  const ConsultScreen({super.key});

  final String expertPhone = "9753855319";
  final String expertWhatsApp = "919753855319";

  Future<void> _launchWhatsApp() async {
    final url = Uri.parse("https://wa.me/$expertWhatsApp");
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  Future<void> _makeCall() async {
    final url = Uri.parse("tel:$expertPhone");
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Consult Expert")),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.premiumGradient),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.support_agent, size: 100, color: AppColors.goldAccent),
                const SizedBox(height: 30),
                const Text(
                  "Need personal guidance?",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textGold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                const Text(
                  "Connect with our master numerologists for a deep dive into your destiny and future predictions.",
                  style: TextStyle(color: AppColors.textSecondary),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                _buildConsultButton(
                  icon: Icons.call,
                  label: "Call Expert",
                  color: Colors.green,
                  onPressed: _makeCall,
                ),
                const SizedBox(height: 16),
                _buildConsultButton(
                  icon: Icons.chat,
                  label: "WhatsApp Message",
                  color: const Color(0xFF25D366),
                  onPressed: _launchWhatsApp,
                ),
                const SizedBox(height: 40),
                const Text("Available 10 AM - 8 PM IST", style: TextStyle(color: Colors.grey)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildConsultButton({required IconData icon, required String label, required Color color, required VoidCallback onPressed}) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, color: Colors.white),
        label: Text(label, style: const TextStyle(fontSize: 18, color: Colors.white)),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }
}
