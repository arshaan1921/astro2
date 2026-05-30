import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/colors.dart';
import '../../../utils/numerology_logic.dart';

class CompatibilityScreen extends StatefulWidget {
  const CompatibilityScreen({super.key});

  @override
  State<CompatibilityScreen> createState() => _CompatibilityScreenState();
}

class _CompatibilityScreenState extends State<CompatibilityScreen> {
  DateTime? _myDob;
  DateTime? _partnerDob;
  int _currentStep = 0;
  bool _showResult = false;
  Map<String, dynamic>? _result;

  Future<void> _selectDate(BuildContext context, bool isPartner) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 365 * 25)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: AppColors.goldAccent,
              onPrimary: Colors.black,
              surface: AppColors.surfaceColor,
              onSurface: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        if (isPartner) {
          _partnerDob = picked;
        } else {
          _myDob = picked;
        }
      });
    }
  }

  void _calculate() {
    if (_myDob != null && _partnerDob != null) {
      setState(() {
        _result = NumerologyLogic.calculateCompatibility(_myDob!, _partnerDob!);
        _showResult = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Love Compatibility"),
        backgroundColor: Colors.transparent,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF2E0249), Color(0xFF000000)],
          ),
        ),
        child: SafeArea(
          child: _showResult ? _buildResultView() : _buildInputView(),
        ),
      ),
    );
  }

  Widget _buildInputView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const Icon(Icons.favorite, size: 80, color: Colors.redAccent).animate(onPlay: (controller) => controller.repeat()).scale(
                duration: 1.seconds,
                begin: const Offset(1, 1),
                end: const Offset(1.1, 1.1),
                curve: Curves.easeInOut,
              ).then().scale(duration: 1.seconds, begin: const Offset(1.1, 1.1), end: const Offset(1, 1)),
          const SizedBox(height: 20),
          const Text(
            "Discover Your Relationship Vibration",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textGold),
          ),
          const SizedBox(height: 40),
          _buildStepCard(
            title: "Your Date of Birth",
            date: _myDob,
            onTap: () => _selectDate(context, false),
            icon: Icons.person,
          ),
          const SizedBox(height: 20),
          _buildStepCard(
            title: "Partner's Date of Birth",
            date: _partnerDob,
            onTap: () => _selectDate(context, true),
            icon: Icons.favorite,
          ),
          const SizedBox(height: 50),
          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              onPressed: (_myDob != null && _partnerDob != null) ? _calculate : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.goldAccent,
                disabledBackgroundColor: Colors.grey.withOpacity(0.2),
              ),
              child: const Text("CHECK COMPATIBILITY", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepCard({required String title, DateTime? date, required VoidCallback onTap, required IconData icon}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: date != null ? AppColors.goldAccent : Colors.white10),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.goldAccent.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: AppColors.goldAccent),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 4),
                  Text(
                    date != null ? DateFormat('dd MMMM yyyy').format(date) : "Select Date",
                    style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const Icon(Icons.calendar_today, color: AppColors.goldAccent, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildResultView() {
    int score = _result?['score'] ?? 0;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 180,
                  height: 180,
                  child: CircularProgressIndicator(
                    value: score / 100,
                    strokeWidth: 12,
                    backgroundColor: Colors.white10,
                    color: AppColors.goldAccent,
                  ),
                ),
                Column(
                  children: [
                    Text("$score%", style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: AppColors.textGold)),
                    const Text("Match", style: TextStyle(color: Colors.white70)),
                  ],
                ),
              ],
            ).animate().fadeIn(duration: 800.ms).scale(delay: 200.ms),
          ),
          const SizedBox(height: 40),
          _buildInfoCard("Love Energy", _result?['loveEnergy'] ?? "", Icons.favorite_border),
          const SizedBox(height: 16),
          _buildInfoCard("Marriage Compatibility", _result?['marriageMatch'] ?? "", Icons.church_outlined),
          const SizedBox(height: 30),
          Row(
            children: [
              Expanded(child: _buildListCard("Strengths", _result?['strengths'] ?? [], Colors.greenAccent)),
              const SizedBox(width: 16),
              Expanded(child: _buildListCard("Weaknesses", _result?['weaknesses'] ?? [], Colors.redAccent)),
            ],
          ),
          const SizedBox(height: 30),
          _buildPremiumSection(),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Compatibility report saved to your profile!")),
                    );
                  },
                  icon: const Icon(Icons.save_outlined),
                  label: const Text("Save Report"),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: OutlinedButton(
                  onPressed: () => setState(() => _showResult = false),
                  child: const Text("Check Another"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(String title, String content, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.goldAccent),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: AppColors.textGold, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(content, style: const TextStyle(color: Colors.white70)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildListCard(String title, List<dynamic> items, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          ...items.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  children: [
                    Icon(Icons.circle, size: 6, color: color),
                    const SizedBox(width: 8),
                    Expanded(child: Text(item, style: const TextStyle(color: Colors.white70, fontSize: 12))),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  Widget _buildPremiumSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.goldAccent.withOpacity(0.2), Colors.black26],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.goldAccent),
      ),
      child: Column(
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.star, color: AppColors.goldAccent),
              SizedBox(width: 10),
              Text("PREMIUM INSIGHTS", style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textGold)),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            "Unlock detailed relationship guidance, future predictions, and long-term stability analysis.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: Colors.white70),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            child: const Text("UNLOCK FULL REPORT"),
          ),
        ],
      ),
    );
  }
}
