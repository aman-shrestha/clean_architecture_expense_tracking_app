import 'package:flutter_bloc/flutter_bloc.dart';



import '../domain/entities/expense.dart';
import '../domain/usecases/add_expense.dart';
import '../domain/usecases/delete_expense.dart';
import '../domain/usecases/get_expense.dart';
import 'expense_state.dart';



class ExpenseCubit extends Cubit<ExpenseState> {


  final AddExpense addExpense;
  final GetExpenses getExpenses;
  final DeleteExpense deleteExpense;



  ExpenseCubit({
    required this.addExpense,
    required this.getExpenses,
    required this.deleteExpense,
  }) : super(ExpenseInitial());



  Future<void> loadExpenses() async {

    emit(ExpenseLoading());

    try {

      final result = await getExpenses();

      emit(
        ExpenseLoaded(result)
      );

    } catch(e) {

      emit(
        ExpenseError(e.toString())
      );

    }

  }



  Future<void> add(
    Expense expense,
  ) async {


    await addExpense(expense);

    loadExpenses();

  }



  Future<void> delete(
    String id,
  ) async {


    await deleteExpense(id);

    loadExpenses();

  }


}