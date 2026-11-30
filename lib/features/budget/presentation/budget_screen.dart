import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:expense_tracker/features/budget/presentation/budget_provider.dart';
import 'package:expense_tracker/features/budget/presentation/add_budget_screen.dart';
import 'package:expense_tracker/features/budget/presentation/widgets/budget_summary_card.dart';
import 'package:expense_tracker/features/budget/presentation/widgets/budget_card.dart';
import 'package:expense_tracker/features/budget/presentation/widgets/budget_empty_state.dart';
import 'package:expense_tracker/features/budget/presentation/widgets/budget_period_selector.dart';
import 'package:expense_tracker/features/transactions/presentation/transaction_provider.dart';

class BudgetScreen extends StatefulWidget {
  const BudgetScreen({super.key});

  @override
  State<BudgetScreen> createState() => _BudgetScreenState();
}

class _BudgetScreenState extends State<BudgetScreen> {
  String _selectedPeriod = 'Monthly';

  void _openAddBudget() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddBudgetScreen()),
    );
  }

  Future<void> _deleteBudget(String budgetId) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete Budget'),
          content: const Text('Are you sure you want to delete this budget?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text('Delete', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );

    if (shouldDelete != true || !mounted) return;

    await context.read<BudgetProvider>().deleteBudget(budgetId);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Budget deleted successfully')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final budgetProvider = context.watch<BudgetProvider>();
    final transactionProvider = context.watch<TransactionProvider>();

    final now = DateTime.now();

    final allBudgets = budgetProvider.budgets;

    final budgets = allBudgets.where((budget) {
      if (_selectedPeriod == 'Weekly') {
        return !budget.startDate.isAfter(now) &&
            !budget.endDate.isBefore(now) &&
            budget.endDate.difference(budget.startDate).inDays <= 7;
      }

      if (_selectedPeriod == 'Monthly') {
        return budget.startDate.year == now.year &&
            budget.startDate.month == now.month;
      }

      return budget.startDate.year == now.year;
    }).toList();

    final transactions = transactionProvider.transactions;

    double totalBudget = 0;
    double totalSpent = 0;

    for (final budget in budgets) {
      totalBudget += budget.amount;
      totalSpent += budgetProvider.getSpentAmount(budget, transactions);
    }

    final remaining = totalBudget - totalSpent;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Budget',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            BudgetPeriodSelector(
              selectedPeriod: _selectedPeriod,
              onPeriodChanged: (period) {
                setState(() {
                  _selectedPeriod = period;
                });
              },
            ),
            const SizedBox(height: 20),

            BudgetSummaryCard(
              totalBudget: totalBudget.toStringAsFixed(2),
              totalSpent: totalSpent.toStringAsFixed(2),
              remaining: remaining.toStringAsFixed(2),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: budgets.isEmpty
                  ? BudgetEmptyState(onAddBudget: _openAddBudget)
                  : ListView.builder(
                      itemCount: budgets.length,
                      itemBuilder: (context, index) {
                        final budget = budgets[index];

                        final spent = budgetProvider.getSpentAmount(
                          budget,
                          transactions,
                        );

                        return BudgetCard(
                          category: budget.category,
                          budgetAmount: budget.amount,
                          spentAmount: spent,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    AddBudgetScreen(budget: budget),
                              ),
                            );
                          },
                          onDelete: () => _deleteBudget(budget.id),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: budgets.isNotEmpty
          ? FloatingActionButton.extended(
              backgroundColor: Theme.of(context).primaryColor,
              foregroundColor: Colors.white,
              extendedPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 14,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              onPressed: _openAddBudget,
              icon: const Icon(Icons.add),
              label: const Text(
                'Add Budget',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            )
          : null,
    );
  }
}
