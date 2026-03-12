import 'package:get_it/get_it.dart';

import 'features/expenses/data/datasource/local_datasource.dart';
import 'features/expenses/data/repositories/expense_repository_impl.dart';
import 'features/expenses/domain/repositories/expense_repository.dart';
import 'features/expenses/domain/usecases/add_expense.dart';
import 'features/expenses/domain/usecases/get_expenses.dart';
import 'features/expenses/presentation/bloc/expense_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {

  /// BLoC
  sl.registerFactory(
    () => ExpenseBloc(
      sl(),
      sl(),
    ),
  );

  /// UseCases
  sl.registerLazySingleton(() => AddExpense(sl()));
  sl.registerLazySingleton(() => GetExpenses(sl()));

  /// Repository
  sl.registerLazySingleton<ExpenseRepository>(
    () => ExpenseRepositoryImpl(sl()),
  );

  /// DataSource
  sl.registerLazySingleton(() => LocalDataSource());
}