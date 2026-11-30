import 'package:flutter/material.dart';
import 'package:expense_tracker/features/budget/data/budget_repository.dart';
import 'package:expense_tracker/features/budget/models/budget_model.dart';
import 'package:expense_tracker/features/transactions/models/transaction_model.dart';

class BudgetProvider extends ChangeNotifier {
  final BudgetRepository _repository;

  BudgetProvider(this._repository);

  List<BudgetModel> _budgets = [];

  List<BudgetModel> get budgets => _budgets;

  double getSpentAmount(
    BudgetModel budget,
    List<TransactionModel> transactions,
  ) {
    double totalSpent = 0;

    for (final transaction in transactions) {
      final isExpense = transaction.type.toLowerCase() == 'expense';
      final matchesCategory =
          transaction.category.toLowerCase() == budget.category.toLowerCase();

      final isWithinBudgetPeriod =
          !transaction.date.isBefore(budget.startDate) &&
          !transaction.date.isAfter(budget.endDate);

      if (isExpense && matchesCategory && isWithinBudgetPeriod) {
        totalSpent += transaction.amount;
      }
    }

    return totalSpent;
  }

  // Load all budgets from the repository.
  void loadBudgets() {
    _budgets = _repository.getBudgets();
    notifyListeners();
  }

  // Add a new budget.
  Future<void> addBudget(BudgetModel budget) async {
    await _repository.addBudget(budget);
    loadBudgets();
  }

  // Update an existing budget.
  Future<void> updateBudget(BudgetModel budget) async {
    await _repository.updateBudget(budget);
    loadBudgets();
  }

  // Delete a budget.
  Future<void> deleteBudget(String id) async {
    await _repository.deleteBudget(id);
    loadBudgets();
  }
}
