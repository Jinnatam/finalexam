import '../../../../core/database/database_helper.dart';
import '../models/expense_model.dart';

class LocalDataSource {

  final dbHelper = DatabaseHelper.instance;

  Future<int> insertExpense(ExpenseModel expense) async {

    final db = await dbHelper.database;

    return await db.insert(
      'expenses',
      expense.toMap(),
    );
  }

  Future<List<ExpenseModel>> getExpenses() async {

    final db = await dbHelper.database;

    final result = await db.query('expenses');

    return result.map((e) => ExpenseModel.fromMap(e)).toList();
  }
}