import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../utils/numerology_logic.dart';

class LoShuGridWidget extends StatelessWidget {
  final DateTime dob;
  const LoShuGridWidget({super.key, required this.dob});

  @override
  Widget build(BuildContext context) {
    final gridData = NumerologyLogic.calculateLoShuGrid(dob);
    
    // Lo Shu Grid Layout:
    // 4 9 2
    // 3 5 7
    // 8 1 6
    final List<int> layout = [4, 9, 2, 3, 5, 7, 8, 1, 6];

    return AspectRatio(
      aspectRatio: 1,
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: 9,
        itemBuilder: (context, index) {
          int number = layout[index];
          int count = gridData[number] ?? 0;
          return _buildGridCell(number, count);
        },
      ),
    );
  }

  Widget _buildGridCell(int number, int count) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: count > 0 ? AppColors.goldAccent : Colors.grey.withOpacity(0.2),
          width: count > 0 ? 2 : 1,
        ),
        boxShadow: count > 0 ? [
          BoxShadow(color: AppColors.goldAccent.withOpacity(0.2), blurRadius: 8)
        ] : null,
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (count > 0)
              Text(
                number.toString() * count,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textGold,
                ),
              )
            else
              Text(
                number.toString(),
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white.withOpacity(0.1),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
