import 'package:hive_flutter/hive_flutter.dart';
import 'package:expense_tracker/database/app_database.dart';
import 'package:expense_tracker/features/budget/models/budget_model.dart';

class BudgetDao {
  final Box<Map> _box = AppDatabase.budgets;

  Future<void> addBudget(BudgetModel budget) async {
    await _box.put(budget.id, {
      'id': budget.id,
      'category': budget.category,
      'amount': budget.amount,
      'startDate': budget.startDate.toIso8601String(),
      'endDate': budget.endDate.toIso8601String(),
    });
  }

  List<BudgetModel> getBudgets() {
    return _box.values.map((data) {
      return BudgetModel(
        id: data['id'] as String,
        category: data['category'] as String,
        amount: (data['amount'] as num).toDouble(),
        startDate: DateTime.parse(data['startDate'] as String),
        endDate: DateTime.parse(data['endDate'] as String),
      );
    }).toList();
  }

  Future<void> updateBudget(BudgetModel budget) async {
    await addBudget(budget);
  }

  Future<void> deleteBudget(String id) async {
    await _box.delete(id);
  }
}
