import 'package:ai_expense_tracker/features/expenses/domain/entities/expense.dart';
import 'package:ai_expense_tracker/features/expenses/domain/repositories/expense_repository.dart';
import 'package:ai_expense_tracker/features/expenses/data/datasource/local_datasource.dart';
import 'package:ai_expense_tracker/features/expenses/data/models/expense_model.dart';

class ExpenseRepositoryImpl implements ExpenseRepository {

  final LocalDataSource localDataSource;

  ExpenseRepositoryImpl(this.localDataSource);

  @override
  Future<void> addExpense(Expense expense) async {
    final model = ExpenseModel(
      id: expense.id,
      store: expense.store,
      amount: expense.amount,
      category: expense.category,
      date: expense.date,
    );

    await localDataSource.insertExpense(model);
  }

  @override
  Future<List<Expense>> getExpenses() async {
    final models = await localDataSource.getExpenses();
    return models.cast<Expense>();
  }
}
