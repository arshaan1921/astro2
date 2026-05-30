import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/colors.dart';
import '../../../utils/numerology_logic.dart';
import '../widgets/lo_shu_grid_widget.dart';

class DOBNumerologyScreen extends StatefulWidget {
  const DOBNumerologyScreen({super.key});

  @override
  State<DOBNumerologyScreen> createState() => _DOBNumerologyScreenState();
}

class _DOBNumerologyScreenState extends State<DOBNumerologyScreen> {
  DateTime? _selectedDate;
  bool _showResult = false;

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 365 * 20)),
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
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
        _showResult = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("DOB Numerology")),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.premiumGradient),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildDatePickerCard(),
              if (_showResult && _selectedDate != null) ...[
                const SizedBox(height: 30),
                _buildAnalysisResult(),
                const SizedBox(height: 30),
                _buildLoShuSection(),
                const SizedBox(height: 30),
                _buildDetailedReportButton(),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDatePickerCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Icon(Icons.event, size: 48, color: AppColors.goldAccent),
            const SizedBox(height: 16),
            const Text("Enter your Date of Birth to reveal your destiny", textAlign: TextAlign.center),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => _selectDate(context),
              child: Text(_selectedDate == null ? "Select DOB" : DateFormat('dd MMM yyyy').format(_selectedDate!)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnalysisResult() {
    int lifePath = NumerologyLogic.calculateLifePathNumber(_selectedDate!);
    int birthNum = NumerologyLogic.calculateBirthNumber(_selectedDate!);

    return Column(
      children: [
        _buildResultCard("Life Path Number", lifePath.toString(), NumerologyLogic.getLifePathMeaning(lifePath)),
        const SizedBox(height: 16),
        _buildResultCard("Birth Number", birthNum.toString(), "Your basic personality and innate talents."),
      ],
    );
  }

  Widget _buildResultCard(String title, String number, String meaning) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(title, style: const TextStyle(color: AppColors.textGold, fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: AppColors.goldAccent, width: 2)),
              child: Text(number, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: AppColors.goldAccent)),
            ),
            const SizedBox(height: 16),
            Text(meaning, textAlign: TextAlign.center, style: const TextStyle(color: AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }

  Widget _buildLoShuSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Your Lo Shu Grid", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textGold)),
        const SizedBox(height: 16),
        LoShuGridWidget(dob: _selectedDate!),
      ],
    );
  }

  Widget _buildDetailedReportButton() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.goldAccent.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.goldAccent),
      ),
      child: Column(
        children: [
          const Text("Want a detailed 20+ page PDF Report?", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ElevatedButton(onPressed: () {}, child: const Text("Get Premium Report")),
        ],
      ),
    );
  }
}
