import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../utils/numerology_logic.dart';

class NameNumerologyScreen extends StatefulWidget {
  const NameNumerologyScreen({super.key});

  @override
  State<NameNumerologyScreen> createState() => _NameNumerologyScreenState();
}

class _NameNumerologyScreenState extends State<NameNumerologyScreen> {
  final _nameController = TextEditingController();
  int? _result;

  void _calculate() {
    if (_nameController.text.isNotEmpty) {
      setState(() {
        _result = NumerologyLogic.calculateChaldeanNameNumber(_nameController.text);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Name Numerology")),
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
                      const Text("Enter your full name to see its vibration", textAlign: TextAlign.center),
                      const SizedBox(height: 20),
                      TextField(
                        controller: _nameController,
                        decoration: const InputDecoration(
                          labelText: "Full Name",
                          prefixIcon: Icon(Icons.person, color: AppColors.goldAccent),
                        ),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(onPressed: _calculate, child: const Text("Calculate")),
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
                        const Text("Name Vibration Number", style: TextStyle(fontSize: 18, color: AppColors.textGold)),
                        const SizedBox(height: 16),
                        Text(
                          _result.toString(),
                          style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: AppColors.goldAccent),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          NumerologyLogic.getLifePathMeaning(_result!),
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
}
