import 'package:expense_tracker/database/daos/budget_dao.dart';
import 'package:expense_tracker/features/budget/models/budget_model.dart';

class BudgetRepository {
  final BudgetDao _budgetDao;

  BudgetRepository(this._budgetDao);

  List<BudgetModel> getBudgets() {
    return _budgetDao.getBudgets();
  }

  Future<void> addBudget(BudgetModel budget) async {
    await _budgetDao.addBudget(budget);
  }

  Future<void> updateBudget(BudgetModel budget) async {
    await _budgetDao.updateBudget(budget);
  }

  Future<void> deleteBudget(String id) async {
    await _budgetDao.deleteBudget(id);
  }
}
