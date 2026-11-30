import 'package:flutter/material.dart';

class BudgetPeriodSelector extends StatelessWidget {
  final String selectedPeriod;
  final ValueChanged<String> onPeriodChanged;

  const BudgetPeriodSelector({
    super.key,
    required this.selectedPeriod,
    required this.onPeriodChanged,
  });

  @override
  Widget build(BuildContext context) {
    const periods = ['Weekly', 'Monthly', 'Yearly'];

    return Row(
      children: periods.map((period) {
        final isSelected = selectedPeriod == period;

        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: ChoiceChip(
              label: Text(period),
              showCheckmark: false,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              selected: isSelected,
              onSelected: (_) => onPeriodChanged(period),

              // Styling for the selected state
              selectedColor: Theme.of(context).primaryColor,

              // Styling for the unselected state
              backgroundColor: Colors.transparent,

              labelStyle: TextStyle(
                color: isSelected ? Colors.white : Colors.black87,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
