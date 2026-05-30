import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../utils/numerology_logic.dart';

class PhoneNumberNumerologyScreen extends StatefulWidget {
  const PhoneNumberNumerologyScreen({super.key});

  @override
  State<PhoneNumberNumerologyScreen> createState() => _PhoneNumberNumerologyScreenState();
}

class _PhoneNumberNumerologyScreenState extends State<PhoneNumberNumerologyScreen> {
  final _phoneController = TextEditingController();
  int? _result;

  void _calculate() {
    if (_phoneController.text.isNotEmpty) {
      setState(() {
        _result = NumerologyLogic.calculatePhoneNumberLuck(_phoneController.text);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Phone Numerology")),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.premiumGradient),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const Text("Enter your phone number to check its luck", textAlign: TextAlign.center),
                      const SizedBox(height: 20),
                      TextField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          labelText: "Phone Number",
                          prefixIcon: Icon(Icons.phone, color: AppColors.goldAccent),
                        ),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(onPressed: _calculate, child: const Text("Check Luck Score")),
                    ],
                  ),
                ),
              ),
              if (_result != null) ...[
                const SizedBox(height: 30),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(30),
                    child: Column(
                      children: [
                        const Text("Luck Score", style: TextStyle(fontSize: 18, color: AppColors.textGold)),
                        const SizedBox(height: 16),
                        Text(
                          _result.toString(),
                          style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: AppColors.goldAccent),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _getPhoneLuckMeaning(_result!),
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String _getPhoneLuckMeaning(int score) {
    if (score == 1 || score == 3 || score == 5 || score == 6 || score == 9) {
      return "This is a very lucky number for personal and business growth.";
    } else if (score == 2 || score == 7) {
      return "This number is good for spiritual growth and harmony.";
    } else {
      return "This number has a neutral vibration. Consider using it carefully for business.";
    }
  }
}
