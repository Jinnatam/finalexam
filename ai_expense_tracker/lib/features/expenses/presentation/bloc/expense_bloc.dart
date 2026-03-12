import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/expense.dart';
import '../../domain/usecases/add_expense.dart';
import '../../domain/usecases/get_expenses.dart';

class ExpenseBloc extends Cubit<List<Expense>> {

  final AddExpense addExpenseUseCase;
  final GetExpenses getExpensesUseCase;

  ExpenseBloc(
    this.addExpenseUseCase,
    this.getExpensesUseCase,
  ) : super([]);

  Future<void> loadExpenses() async {

    final expenses = await getExpensesUseCase();

    emit(expenses);
  }

  Future<void> addExpense(Expense expense) async {

    await addExpenseUseCase(expense);

    loadExpenses();
  }
}