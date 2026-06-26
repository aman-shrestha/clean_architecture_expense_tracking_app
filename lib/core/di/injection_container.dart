import 'package:get_it/get_it.dart';

import '../../features/calculator/cubit/calculator_cubit.dart';
import '../../features/personal_expense/cubit/expense_cubit.dart';
import '../../features/personal_expense/data/repositories/expense_repository_impl.dart';
import '../../features/personal_expense/domain/entities/repositories/expense_repository.dart';
import '../../features/personal_expense/domain/usecases/add_expense.dart';
import '../../features/personal_expense/domain/usecases/delete_expense.dart';
import '../../features/personal_expense/domain/usecases/get_expense.dart';

import '../../features/group_expense/cubit/group_expense_cubit.dart';

import '../calculator/expression_engine.dart';


final sl = GetIt.instance;


Future<void> initDependencies() async {

  // Repository
  if (!sl.isRegistered<ExpenseRepository>()) {
    sl.registerLazySingleton<ExpenseRepository>(
      () => ExpenseRepositoryImpl(),
    );
  }


  // UseCases
  if (!sl.isRegistered<AddExpense>()) {
    sl.registerLazySingleton(
      () => AddExpense(sl()),
    );
  }


  if (!sl.isRegistered<GetExpenses>()) {
    sl.registerLazySingleton(
      () => GetExpenses(sl()),
    );
  }


  if (!sl.isRegistered<DeleteExpense>()) {
    sl.registerLazySingleton(
      () => DeleteExpense(sl()),
    );
  }



  // Expense Cubit
  if (!sl.isRegistered<ExpenseCubit>()) {
    sl.registerFactory(
      () => ExpenseCubit(
        addExpense: sl(),
        getExpenses: sl(),
        deleteExpense: sl(),
      ),
    );
  }



  // Calculator
  if (!sl.isRegistered<ExpressionEngine>()) {
    sl.registerLazySingleton(
      () => ExpressionEngine(),
    );
  }


  if (!sl.isRegistered<CalculatorCubit>()) {
    sl.registerFactory(
      () => CalculatorCubit(
        sl(),
      ),
    );
  }



  // Group Expense
  if (!sl.isRegistered<GroupExpenseCubit>()) {
    sl.registerFactory(
      () => GroupExpenseCubit(),
    );
  }

}